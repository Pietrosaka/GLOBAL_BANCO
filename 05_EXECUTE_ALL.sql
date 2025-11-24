-- =====================================================
-- SCRIPT MESTRE DE EXECUÇÃO
-- TEMA: O FUTURO DO TRABALHO
-- Execute este script na ordem para criar todo o banco
-- =====================================================

SET SERVEROUTPUT ON;
SET ECHO ON;

PROMPT ====================================================
PROMPT INICIANDO CRIAÇÃO DO BANCO DE DADOS
PROMPT TEMA: O FUTURO DO TRABALHO
PROMPT ====================================================
PROMPT

PROMPT [1/5] Criando tabelas, sequences e constraints...
@@01_CREATE_TABLES.sql

PROMPT
PROMPT [2/5] Criando packages (procedures e funções)...
@@02_CREATE_PACKAGES.sql

PROMPT
PROMPT [3/5] Criando triggers de auditoria...
@@03_CREATE_TRIGGERS.sql

PROMPT
PROMPT [4/5] Carregando dados (mínimo 10 registros por tabela)...
@@04_LOAD_DATA.sql

PROMPT
PROMPT [5/5] Executando demonstrações...
@@06_DEMONSTRACAO.sql

PROMPT
PROMPT ====================================================
PROMPT CRIAÇÃO CONCLUÍDA COM SUCESSO!
PROMPT ====================================================

