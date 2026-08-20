# FinTech Ledger Core

Sistema de processamento de transações financeiras e controle de livro-razão (Ledger) desenvolvido em Java 21 e Spring Boot 3, com foco em alta concorrência, consistência ACID e otimização avançada de banco de dados relacional.

## Arquitetura e Decisões Técnicas

O projeto foi construído para resolver problemas críticos de sistemas financeiros, como condições de corrida (*race conditions*), deadlocks e consistência de saldo em tempo real.

### Principais Componentes:
- **Controle Concorrente (Pessimistic Locking):** Utilização de bloqueio de linhas no banco de dados (`SELECT ... FOR UPDATE`) para garantir que transações simultâneas na mesma conta não causem inconsistências de saldo.
- **Partidas Dobradas (Double-Entry Bookkeeping):** Estrutura de dados relacional projetada para assegurar que toda movimentação financeira possua contrapartida exata.
- **Stored Procedures Atômicas:** Lógica crítica de transferência executada diretamente no SGBD para minimizar latência de rede e garantir atomicidade via transações de banco de dados.

## Tecnologias Utilizadas
- **Java 21** (LTS)
- **Spring Boot 3** (Data JPA, Transaction Management)
- **PostgreSQL / SQL Server** (Constraints, Indexes, PL/pgSQL)
- **Maven**

## Estrutura do Banco de Dados

Os scripts DDL completos e procedures de transferência encontram-se na pasta `database/`. 

- `schema.sql`: Criação de tabelas com restrições de domínio (`CHECK (balance >= 0)`) e índices B-Tree para consultas de extrato.
- `procedures.sql`: Função PL/pgSQL para execução atômica de transferências com ordenação de IDs para prevenção de deadlocks.

## Como Executar

1. Clone o repositório.
2. Configure a string de conexão com seu banco PostgreSQL em `application.properties`.
3. Execute os scripts SQL localizados em `database/` para preparar o ambiente.
4. Execute o projeto via Maven:
   ```bash
   mvn spring-boot:run
   ```
