-- =====================================================
-- SCRIPT DE DEMONSTRAÇÃO
-- TEMA: O FUTURO DO TRABALHO
-- Demonstra todas as funcionalidades implementadas
-- =====================================================

SET SERVEROUTPUT ON;
SET PAGESIZE 1000;
SET LINESIZE 200;

PROMPT ====================================================
PROMPT DEMONSTRAÇÃO DAS FUNCIONALIDADES
PROMPT ====================================================
PROMPT

-- =====================================================
-- 1. DEMONSTRAÇÃO: Função 1 - Conversão Manual para JSON
-- =====================================================
PROMPT
PROMPT [1] FUNÇÃO 1: CONVERSÃO MANUAL PARA JSON
PROMPT ====================================================
PROMPT Convertendo dados do usuário ID=1 para JSON (sem built-ins):
PROMPT

DECLARE
    v_json CLOB;
BEGIN
    v_json := PKG_RELATORIO.CONVERTER_USUARIO_JSON(1);
    DBMS_OUTPUT.PUT_LINE('Resultado JSON:');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE(v_json);
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
END;
/

PROMPT
PROMPT Testando tratamento de exceções (usuário inexistente):
PROMPT

DECLARE
    v_json CLOB;
BEGIN
    v_json := PKG_RELATORIO.CONVERTER_USUARIO_JSON(999);
    DBMS_OUTPUT.PUT_LINE('Resultado JSON (erro tratado):');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE(v_json);
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
END;
/

-- =====================================================
-- 2. DEMONSTRAÇÃO: Função 2 - Validação e Cálculos com REGEXP
-- =====================================================
PROMPT
PROMPT [2] FUNÇÃO 2: VALIDAÇÃO E CÁLCULO DE COMPATIBILIDADE
PROMPT ====================================================
PROMPT Calculando compatibilidade entre usuário e vaga:
PROMPT

DECLARE
    v_json CLOB;
BEGIN
    -- Usuário 2 (Maria - Analista de Dados) e Vaga 2 (Cientista de Dados)
    v_json := PKG_RELATORIO.CALCULAR_COMPATIBILIDADE_VAGA(2, 2);
    DBMS_OUTPUT.PUT_LINE('Resultado do cálculo de compatibilidade:');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE(v_json);
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
END;
/

PROMPT
PROMPT Testando validação REGEXP (e-mail e código de usuário):
PROMPT

DECLARE
    v_json CLOB;
BEGIN
    -- Teste com usuário válido
    v_json := PKG_RELATORIO.CALCULAR_COMPATIBILIDADE_VAGA(4, 4);
    DBMS_OUTPUT.PUT_LINE('Compatibilidade Usuário 4 x Vaga 4:');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE(v_json);
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
END;
/

-- =====================================================
-- 3. DEMONSTRAÇÃO: Procedure de Exportação de Dataset JSON
-- =====================================================
PROMPT
PROMPT [3] PROCEDURE: EXPORTAÇÃO DE DATASET COMPLETO EM JSON
PROMPT ====================================================
PROMPT Exportando dataset completo (primeiros 2000 caracteres):
PROMPT

DECLARE
    v_json CLOB;
BEGIN
    PKG_RELATORIO.EXPORTAR_DATASET_JSON(v_json);
    DBMS_OUTPUT.PUT_LINE('Dataset exportado (amostra):');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE(SUBSTR(v_json, 1, 2000) || '...');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Tamanho total do JSON: ' || LENGTH(v_json) || ' caracteres');
END;
/

-- =====================================================
-- 4. DEMONSTRAÇÃO: Validação REGEXP
-- =====================================================
PROMPT
PROMPT [4] VALIDAÇÃO REGEXP (E-MAIL E CPF)
PROMPT ====================================================
PROMPT Testando validação de e-mail:
PROMPT

DECLARE
    v_valido BOOLEAN;
BEGIN
    v_valido := PKG_USUARIO.VALIDAR_EMAIL('usuario@dominio.com');
    DBMS_OUTPUT.PUT_LINE('E-mail "usuario@dominio.com": ' || CASE WHEN v_valido THEN 'VÁLIDO' ELSE 'INVÁLIDO' END);
    
    v_valido := PKG_USUARIO.VALIDAR_EMAIL('email-invalido');
    DBMS_OUTPUT.PUT_LINE('E-mail "email-invalido": ' || CASE WHEN v_valido THEN 'VÁLIDO' ELSE 'INVÁLIDO' END);
    
    v_valido := PKG_USUARIO.VALIDAR_CPF('123.456.789-00');
    DBMS_OUTPUT.PUT_LINE('CPF "123.456.789-00": ' || CASE WHEN v_valido THEN 'VÁLIDO' ELSE 'INVÁLIDO' END);
    
    v_valido := PKG_USUARIO.VALIDAR_CPF('12345678900');
    DBMS_OUTPUT.PUT_LINE('CPF "12345678900": ' || CASE WHEN v_valido THEN 'VÁLIDO' ELSE 'INVÁLIDO' END);
END;
/

-- =====================================================
-- 5. DEMONSTRAÇÃO: Triggers de Auditoria
-- =====================================================
PROMPT
PROMPT [5] TRIGGERS DE AUDITORIA
PROMPT ====================================================
PROMPT Verificando registros de auditoria:
PROMPT

SELECT 
    TABELA_AFETADA,
    OPERACAO,
    COUNT(*) AS TOTAL_OPERACOES
FROM AUDITORIA
GROUP BY TABELA_AFETADA, OPERACAO
ORDER BY TABELA_AFETADA, OPERACAO;

PROMPT
PROMPT Últimas 10 operações de auditoria:
PROMPT

SELECT 
    ID_AUDITORIA,
    TABELA_AFETADA,
    OPERACAO,
    ID_REGISTRO,
    TO_CHAR(DATA_OPERACAO, 'DD/MM/YYYY HH24:MI:SS') AS DATA_OPERACAO
FROM (
    SELECT * FROM AUDITORIA
    ORDER BY DATA_OPERACAO DESC
)
WHERE ROWNUM <= 10;

-- =====================================================
-- 6. DEMONSTRAÇÃO: Consultas do Tema
-- =====================================================
PROMPT
PROMPT [6] CONSULTAS RELACIONADAS AO TEMA
PROMPT ====================================================
PROMPT Top 5 usuários com mais competências:
PROMPT

SELECT 
    u.NOME,
    u.PROFISSAO_ATUAL,
    COUNT(uc.ID_COMPETENCIA) AS TOTAL_COMPETENCIAS
FROM USUARIO u
LEFT JOIN USUARIO_COMPETENCIA uc ON u.ID_USUARIO = uc.ID_USUARIO
GROUP BY u.ID_USUARIO, u.NOME, u.PROFISSAO_ATUAL
ORDER BY TOTAL_COMPETENCIAS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT Vagas com maior número de candidaturas:
PROMPT

SELECT 
    v.TITULO,
    v.EMPRESA,
    COUNT(c.ID_CANDIDATURA) AS TOTAL_CANDIDATURAS,
    AVG(c.SCORE_COMPATIBILIDADE) AS SCORE_MEDIO
FROM VAGA v
LEFT JOIN CANDIDATURA c ON v.ID_VAGA = c.ID_VAGA
GROUP BY v.ID_VAGA, v.TITULO, v.EMPRESA
ORDER BY TOTAL_CANDIDATURAS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT Cursos mais populares:
PROMPT

SELECT 
    c.NOME,
    c.INSTITUICAO,
    COUNT(uc.ID_USUARIO) AS TOTAL_INSCRITOS,
    AVG(uc.NOTA_FINAL) AS NOTA_MEDIA
FROM CURSO c
LEFT JOIN USUARIO_CURSO uc ON c.ID_CURSO = uc.ID_CURSO
GROUP BY c.ID_CURSO, c.NOME, c.INSTITUICAO
ORDER BY TOTAL_INSCRITOS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT Competências mais demandadas nas vagas:
PROMPT

SELECT 
    comp.NOME,
    comp.CATEGORIA,
    COUNT(vc.ID_VAGA) AS TOTAL_VAGAS,
    SUM(CASE WHEN vc.OBRIGATORIA = 'S' THEN 1 ELSE 0 END) AS VAGAS_OBRIGATORIAS
FROM COMPETENCIA comp
INNER JOIN VAGA_COMPETENCIA vc ON comp.ID_COMPETENCIA = vc.ID_COMPETENCIA
GROUP BY comp.ID_COMPETENCIA, comp.NOME, comp.CATEGORIA
ORDER BY TOTAL_VAGAS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT ====================================================
PROMPT DEMONSTRAÇÃO CONCLUÍDA!
PROMPT ====================================================

