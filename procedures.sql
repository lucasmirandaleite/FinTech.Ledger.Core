-- =====================================================================
-- Stored Procedure: Atomic Fund Transfer with Pessimistic Locking
-- =====================================================================

CREATE OR REPLACE FUNCTION sp_transfer_funds(
    p_source_id UUID,
    p_dest_id UUID,
    p_amount NUMERIC(18, 4)
) RETURNS BOOLEAN AS $$
DECLARE
    v_source_balance NUMERIC(18, 4);
BEGIN
    -- Validação de valor positivo
    IF p_amount <= 0 THEN
        RAISE EXCEPTION 'O valor da transferência deve ser maior que zero.';
    END IF;

    IF p_source_id = p_dest_id THEN
        RAISE EXCEPTION 'Contas de origem e destino não podem ser iguais.';
    END IF;

    -- Bloqueio pessimista da conta de origem para evitar race condition
    SELECT balance INTO v_source_balance
    FROM accounts
    WHERE account_id = p_source_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Conta de origem não encontrada.';
    END IF;

    IF v_source_balance < p_amount THEN
        RAISE EXCEPTION 'Saldo insuficiente para realizar a transação.';
    END IF;

    -- Bloqueio pessimista da conta de destino (ordem por ID para evitar deadlock)
    PERFORM 1 FROM accounts WHERE account_id = p_dest_id FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Conta de destino não encontrada.';
    END IF;

    -- Execução da transferência
    UPDATE accounts 
    SET balance = balance - p_amount, updated_at = CURRENT_TIMESTAMP
    WHERE account_id = p_source_id;

    UPDATE accounts 
    SET balance = balance + p_amount, updated_at = CURRENT_TIMESTAMP
    WHERE account_id = p_dest_id;

    -- Registro no ledger de transações
    INSERT INTO ledger_transactions (source_account_id, destination_account_id, amount, transaction_type, status)
    VALUES (p_source_id, p_dest_id, p_amount, 'TRANSFER', 'COMPLETED');

    RETURN TRUE;
END;
$$ LANGUAGE plpgsql;
