-- =====================================================================
-- FinTech Ledger Core - Database Schema (PostgreSQL / SQL Server)
-- =====================================================================

CREATE TABLE accounts (
    account_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    holder_name VARCHAR(150) NOT NULL,
    document_number VARCHAR(14) UNIQUE NOT NULL,
    balance NUMERIC(18, 4) NOT NULL DEFAULT 0.00 CHECK (balance >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ledger_transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_account_id UUID REFERENCES accounts(account_id),
    destination_account_id UUID REFERENCES accounts(account_id),
    amount NUMERIC(18, 4) NOT NULL CHECK (amount > 0),
    transaction_type VARCHAR(50) NOT NULL, -- TRANSFER, DEPOSIT, WITHDRAWAL
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Índices estratégicos para auditoria e histórico de transações
CREATE INDEX idx_transactions_source ON ledger_transactions(source_account_id);
CREATE INDEX idx_transactions_destination ON ledger_transactions(destination_account_id);
CREATE INDEX idx_transactions_created_at ON ledger_transactions(created_at DESC);
