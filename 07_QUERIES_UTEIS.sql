-- =====================================================
-- QUERIES ÚTEIS PARA VERIFICAÇÃO E ANÁLISE
-- TEMA: O FUTURO DO TRABALHO
-- =====================================================

SET PAGESIZE 1000;
SET LINESIZE 200;

-- =====================================================
-- VERIFICAÇÃO DE ESTRUTURA
-- =====================================================

PROMPT ====================================================
PROMPT VERIFICAÇÃO DE ESTRUTURA DO BANCO
PROMPT ====================================================

PROMPT
PROMPT 1. Tabelas criadas:
SELECT table_name, num_rows 
FROM user_tables 
ORDER BY table_name;

PROMPT
PROMPT 2. Sequences criadas:
SELECT sequence_name, last_number 
FROM user_sequences 
ORDER BY sequence_name;

PROMPT
PROMPT 3. Packages criados:
SELECT object_name, object_type, status
FROM user_objects 
WHERE object_type IN ('PACKAGE', 'PACKAGE BODY')
ORDER BY object_name, object_type;

PROMPT
PROMPT 4. Triggers criados:
SELECT trigger_name, table_name, triggering_event, status
FROM user_triggers
ORDER BY table_name, trigger_name;

PROMPT
PROMPT 5. Constraints criadas:
SELECT constraint_name, constraint_type, table_name
FROM user_constraints
WHERE constraint_type IN ('P', 'R', 'C')
ORDER BY table_name, constraint_type;

-- =====================================================
-- VERIFICAÇÃO DE DADOS
-- =====================================================

PROMPT
PROMPT ====================================================
PROMPT VERIFICAÇÃO DE DADOS CARREGADOS
PROMPT ====================================================

PROMPT
PROMPT 1. Contagem de registros por tabela:
SELECT 'USUARIO' AS tabela, COUNT(*) AS total FROM USUARIO
UNION ALL SELECT 'VAGA', COUNT(*) FROM VAGA
UNION ALL SELECT 'COMPETENCIA', COUNT(*) FROM COMPETENCIA
UNION ALL SELECT 'CURSO', COUNT(*) FROM CURSO
UNION ALL SELECT 'USUARIO_COMPETENCIA', COUNT(*) FROM USUARIO_COMPETENCIA
UNION ALL SELECT 'VAGA_COMPETENCIA', COUNT(*) FROM VAGA_COMPETENCIA
UNION ALL SELECT 'CURSO_COMPETENCIA', COUNT(*) FROM CURSO_COMPETENCIA
UNION ALL SELECT 'USUARIO_CURSO', COUNT(*) FROM USUARIO_CURSO
UNION ALL SELECT 'CANDIDATURA', COUNT(*) FROM CANDIDATURA
UNION ALL SELECT 'HISTORICO_LOGIN', COUNT(*) FROM HISTORICO_LOGIN
UNION ALL SELECT 'AUDITORIA', COUNT(*) FROM AUDITORIA
ORDER BY tabela;

-- =====================================================
-- ANÁLISES DO TEMA
-- =====================================================

PROMPT
PROMPT ====================================================
PROMPT ANÁLISES RELACIONADAS AO TEMA
PROMPT ====================================================

PROMPT
PROMPT 1. Usuários e suas competências:
SELECT 
    u.NOME,
    u.PROFISSAO_ATUAL,
    LISTAGG(c.NOME, ', ') WITHIN GROUP (ORDER BY c.NOME) AS COMPETENCIAS
FROM USUARIO u
LEFT JOIN USUARIO_COMPETENCIA uc ON u.ID_USUARIO = uc.ID_USUARIO
LEFT JOIN COMPETENCIA c ON uc.ID_COMPETENCIA = c.ID_COMPETENCIA
GROUP BY u.ID_USUARIO, u.NOME, u.PROFISSAO_ATUAL
ORDER BY u.NOME;

PROMPT
PROMPT 2. Vagas e competências requeridas:
SELECT 
    v.TITULO,
    v.EMPRESA,
    LISTAGG(c.NOME || CASE WHEN vc.OBRIGATORIA = 'S' THEN ' (Obrigatória)' ELSE '' END, ', ') 
        WITHIN GROUP (ORDER BY vc.OBRIGATORIA DESC, c.NOME) AS COMPETENCIAS
FROM VAGA v
LEFT JOIN VAGA_COMPETENCIA vc ON v.ID_VAGA = vc.ID_VAGA
LEFT JOIN COMPETENCIA c ON vc.ID_COMPETENCIA = c.ID_COMPETENCIA
GROUP BY v.ID_VAGA, v.TITULO, v.EMPRESA
ORDER BY v.TITULO;

PROMPT
PROMPT 3. Candidaturas com scores de compatibilidade:
SELECT 
    u.NOME AS CANDIDATO,
    v.TITULO AS VAGA,
    v.EMPRESA,
    c.SCORE_COMPATIBILIDADE,
    c.STATUS,
    TO_CHAR(c.DATA_CANDIDATURA, 'DD/MM/YYYY') AS DATA_CANDIDATURA
FROM CANDIDATURA c
INNER JOIN USUARIO u ON c.ID_USUARIO = u.ID_USUARIO
INNER JOIN VAGA v ON c.ID_VAGA = v.ID_VAGA
ORDER BY c.SCORE_COMPATIBILIDADE DESC NULLS LAST;

PROMPT
PROMPT 4. Cursos e competências desenvolvidas:
SELECT 
    cur.NOME AS CURSO,
    cur.INSTITUICAO,
    LISTAGG(c.NOME, ', ') WITHIN GROUP (ORDER BY c.NOME) AS COMPETENCIAS_DESENVOLVIDAS
FROM CURSO cur
LEFT JOIN CURSO_COMPETENCIA cc ON cur.ID_CURSO = cc.ID_CURSO
LEFT JOIN COMPETENCIA c ON cc.ID_COMPETENCIA = c.ID_COMPETENCIA
GROUP BY cur.ID_CURSO, cur.NOME, cur.INSTITUICAO
ORDER BY cur.NOME;

PROMPT
PROMPT 5. Usuários e cursos realizados:
SELECT 
    u.NOME,
    cur.NOME AS CURSO,
    cur.INSTITUICAO,
    uc.NOTA_FINAL,
    CASE WHEN uc.CERTIFICADO = 'S' THEN 'Sim' ELSE 'Não' END AS CERTIFICADO,
    TO_CHAR(uc.DATA_CONCLUSAO, 'DD/MM/YYYY') AS DATA_CONCLUSAO
FROM USUARIO_CURSO uc
INNER JOIN USUARIO u ON uc.ID_USUARIO = u.ID_USUARIO
INNER JOIN CURSO cur ON uc.ID_CURSO = cur.ID_CURSO
ORDER BY u.NOME, uc.DATA_CONCLUSAO DESC NULLS LAST;

-- =====================================================
-- VERIFICAÇÃO DE AUDITORIA
-- =====================================================

PROMPT
PROMPT ====================================================
PROMPT VERIFICAÇÃO DE AUDITORIA
PROMPT ====================================================

PROMPT
PROMPT 1. Resumo de operações por tabela:
SELECT 
    TABELA_AFETADA,
    OPERACAO,
    COUNT(*) AS TOTAL,
    MIN(DATA_OPERACAO) AS PRIMEIRA_OPERACAO,
    MAX(DATA_OPERACAO) AS ULTIMA_OPERACAO
FROM AUDITORIA
GROUP BY TABELA_AFETADA, OPERACAO
ORDER BY TABELA_AFETADA, OPERACAO;

PROMPT
PROMPT 2. Últimas 20 operações de auditoria:
SELECT 
    ID_AUDITORIA,
    TABELA_AFETADA,
    OPERACAO,
    ID_REGISTRO,
    TO_CHAR(DATA_OPERACAO, 'DD/MM/YYYY HH24:MI:SS') AS DATA_OPERACAO,
    ID_USUARIO
FROM (
    SELECT * FROM AUDITORIA
    ORDER BY DATA_OPERACAO DESC
)
WHERE ROWNUM <= 20;

-- =====================================================
-- TESTES DE FUNÇÕES
-- =====================================================

PROMPT
PROMPT ====================================================
PROMPT TESTES DE FUNÇÕES JSON
PROMPT ====================================================

PROMPT
PROMPT 1. Teste da função CONVERTER_USUARIO_JSON:
SELECT PKG_RELATORIO.CONVERTER_USUARIO_JSON(1) AS JSON_USUARIO_1 FROM DUAL;

PROMPT
PROMPT 2. Teste da função CALCULAR_COMPATIBILIDADE_VAGA:
SELECT PKG_RELATORIO.CALCULAR_COMPATIBILIDADE_VAGA(2, 2) AS COMPATIBILIDADE FROM DUAL;

PROMPT
PROMPT 3. Teste de validação de e-mail:
SELECT 
    'joao.silva@email.com' AS email,
    CASE WHEN PKG_USUARIO.VALIDAR_EMAIL('joao.silva@email.com') THEN 'VÁLIDO' ELSE 'INVÁLIDO' END AS resultado
FROM DUAL
UNION ALL
SELECT 
    'email-invalido',
    CASE WHEN PKG_USUARIO.VALIDAR_EMAIL('email-invalido') THEN 'VÁLIDO' ELSE 'INVÁLIDO' END
FROM DUAL;

PROMPT
PROMPT 4. Teste de validação de CPF:
SELECT 
    '123.456.789-00' AS cpf,
    CASE WHEN PKG_USUARIO.VALIDAR_CPF('123.456.789-00') THEN 'VÁLIDO' ELSE 'INVÁLIDO' END AS resultado
FROM DUAL
UNION ALL
SELECT 
    '12345678900',
    CASE WHEN PKG_USUARIO.VALIDAR_CPF('12345678900') THEN 'VÁLIDO' ELSE 'INVÁLIDO' END
FROM DUAL;

-- =====================================================
-- ESTATÍSTICAS GERAIS
-- =====================================================

PROMPT
PROMPT ====================================================
PROMPT ESTATÍSTICAS GERAIS
PROMPT ====================================================

PROMPT
PROMPT 1. Distribuição de competências por categoria:
SELECT 
    CATEGORIA,
    COUNT(*) AS TOTAL,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM COMPETENCIA), 2) AS PERCENTUAL
FROM COMPETENCIA
GROUP BY CATEGORIA
ORDER BY TOTAL DESC;

PROMPT
PROMPT 2. Distribuição de vagas por modalidade:
SELECT 
    MODALIDADE,
    COUNT(*) AS TOTAL,
    ROUND(AVG(SALARIO_MIN), 2) AS SALARIO_MIN_MEDIO,
    ROUND(AVG(SALARIO_MAX), 2) AS SALARIO_MAX_MEDIO
FROM VAGA
GROUP BY MODALIDADE
ORDER BY TOTAL DESC;

PROMPT
PROMPT 3. Distribuição de cursos por modalidade:
SELECT 
    MODALIDADE,
    COUNT(*) AS TOTAL,
    ROUND(AVG(CARGA_HORARIA), 2) AS CARGA_HORARIA_MEDIA,
    ROUND(AVG(VALOR), 2) AS VALOR_MEDIO
FROM CURSO
GROUP BY MODALIDADE
ORDER BY TOTAL DESC;

PROMPT
PROMPT 4. Top 5 competências mais procuradas pelos usuários:
SELECT 
    c.NOME,
    c.CATEGORIA,
    COUNT(uc.ID_USUARIO) AS TOTAL_USUARIOS,
    ROUND(AVG(uc.NIVEL_PROFICIENCIA), 2) AS NIVEL_MEDIO
FROM COMPETENCIA c
INNER JOIN USUARIO_COMPETENCIA uc ON c.ID_COMPETENCIA = uc.ID_COMPETENCIA
GROUP BY c.ID_COMPETENCIA, c.NOME, c.CATEGORIA
ORDER BY TOTAL_USUARIOS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT 5. Top 5 competências mais demandadas nas vagas:
SELECT 
    c.NOME,
    c.CATEGORIA,
    COUNT(vc.ID_VAGA) AS TOTAL_VAGAS,
    SUM(CASE WHEN vc.OBRIGATORIA = 'S' THEN 1 ELSE 0 END) AS OBRIGATORIAS
FROM COMPETENCIA c
INNER JOIN VAGA_COMPETENCIA vc ON c.ID_COMPETENCIA = vc.ID_COMPETENCIA
GROUP BY c.ID_COMPETENCIA, c.NOME, c.CATEGORIA
ORDER BY TOTAL_VAGAS DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT ====================================================
PROMPT FIM DAS QUERIES ÚTEIS
PROMPT ====================================================

