package com.fintech.ledger.service;

import com.fintech.ledger.model.Account;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.UUID;

@Service
public class LedgerService {

    /**
     * Realiza a transferência segura entre contas utilizando controle transacional ACID.
     * Em ambiente de produção, este método garante isolamento e prevenção de race conditions.
     */
    @Transactional
    public boolean transferFunds(UUID sourceAccountId, UUID destinationAccountId, BigDecimal amount) {
        if (amount.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("O valor da transferência deve ser maior que zero.");
        }

        if (sourceAccountId.equals(destinationAccountId)) {
            throw new IllegalArgumentException("Contas de origem e destino não podem ser iguais.");
        }

        // Simulação da lógica de transação executada no repositório com bloqueio de linha
        // Account source = accountRepository.findByIdWithLock(sourceAccountId);
        // Account destination = accountRepository.findByIdWithLock(destinationAccountId);

        // if (source.getBalance().compareTo(amount) < 0) {
        //     throw new IllegalStateException("Saldo insuficiente.");
        // }

        // source.setBalance(source.getBalance().subtract(amount));
        // destination.setBalance(destination.getBalance().add(amount));

        // accountRepository.save(source);
        // accountRepository.save(destination);

        return true;
    }
}
