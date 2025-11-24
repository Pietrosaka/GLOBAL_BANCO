-- =====================================================
-- PACKAGES PL/SQL
-- TEMA: O FUTURO DO TRABALHO
-- =====================================================

-- =====================================================
-- PACKAGE: PKG_USUARIO
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_USUARIO AS
    
    -- Procedures de Inserção
    PROCEDURE INSERIR_USUARIO(
        p_nome IN VARCHAR2,
        p_email IN VARCHAR2,
        p_cpf IN VARCHAR2,
        p_data_nascimento IN DATE,
        p_profissao_atual IN VARCHAR2 DEFAULT NULL,
        p_cidade IN VARCHAR2 DEFAULT NULL,
        p_estado IN VARCHAR2 DEFAULT NULL,
        p_status IN VARCHAR2 DEFAULT 'ATIVO',
        p_id_usuario OUT NUMBER
    );
    
    PROCEDURE INSERIR_USUARIO_COMPETENCIA(
        p_id_usuario IN NUMBER,
        p_id_competencia IN NUMBER,
        p_nivel_proficiencia IN NUMBER,
        p_id_usuario_competencia OUT NUMBER
    );
    
    PROCEDURE INSERIR_HISTORICO_LOGIN(
        p_id_usuario IN NUMBER,
        p_ip_address IN VARCHAR2 DEFAULT NULL,
        p_dispositivo IN VARCHAR2 DEFAULT NULL,
        p_id_login OUT NUMBER
    );
    
    -- Função de Validação
    FUNCTION VALIDAR_EMAIL(p_email IN VARCHAR2) RETURN BOOLEAN;
    FUNCTION VALIDAR_CPF(p_cpf IN VARCHAR2) RETURN BOOLEAN;
    
END PKG_USUARIO;
/

CREATE OR REPLACE PACKAGE BODY PKG_USUARIO AS
    
    PROCEDURE INSERIR_USUARIO(
        p_nome IN VARCHAR2,
        p_email IN VARCHAR2,
        p_cpf IN VARCHAR2,
        p_data_nascimento IN DATE,
        p_profissao_atual IN VARCHAR2 DEFAULT NULL,
        p_cidade IN VARCHAR2 DEFAULT NULL,
        p_estado IN VARCHAR2 DEFAULT NULL,
        p_status IN VARCHAR2 DEFAULT 'ATIVO',
        p_id_usuario OUT NUMBER
    ) IS
        v_email_valido BOOLEAN;
        v_cpf_valido BOOLEAN;
    BEGIN
        -- Validações
        IF p_nome IS NULL OR LENGTH(TRIM(p_nome)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Erro: Nome do usuário é obrigatório.');
        END IF;
        
        v_email_valido := VALIDAR_EMAIL(p_email);
        IF NOT v_email_valido THEN
            RAISE_APPLICATION_ERROR(-20002, 'Erro: E-mail inválido. Formato esperado: usuario@dominio.com');
        END IF;
        
        v_cpf_valido := VALIDAR_CPF(p_cpf);
        IF NOT v_cpf_valido THEN
            RAISE_APPLICATION_ERROR(-20003, 'Erro: CPF inválido. Formato esperado: XXX.XXX.XXX-XX');
        END IF;
        
        IF p_data_nascimento IS NULL THEN
            RAISE_APPLICATION_ERROR(-20004, 'Erro: Data de nascimento é obrigatória.');
        END IF;
        
        -- Inserção
        SELECT SEQ_USUARIO.NEXTVAL INTO p_id_usuario FROM DUAL;
        
        INSERT INTO USUARIO (
            ID_USUARIO, NOME, EMAIL, CPF, DATA_NASCIMENTO,
            PROFISSAO_ATUAL, CIDADE, ESTADO, STATUS, DATA_CADASTRO
        ) VALUES (
            p_id_usuario, p_nome, p_email, p_cpf, p_data_nascimento,
            p_profissao_atual, p_cidade, p_estado, p_status, SYSDATE
        );
        
        DBMS_OUTPUT.PUT_LINE('Usuário inserido com sucesso! ID: ' || p_id_usuario);
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20005, 'Erro: E-mail ou CPF já cadastrado no sistema.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao inserir usuário: ' || SQLERRM);
            RAISE;
    END INSERIR_USUARIO;
    
    PROCEDURE INSERIR_USUARIO_COMPETENCIA(
        p_id_usuario IN NUMBER,
        p_id_competencia IN NUMBER,
        p_nivel_proficiencia IN NUMBER,
        p_id_usuario_competencia OUT NUMBER
    ) IS
    BEGIN
        IF p_id_usuario IS NULL THEN
            RAISE_APPLICATION_ERROR(-20010, 'Erro: ID do usuário é obrigatório.');
        END IF;
        
        IF p_id_competencia IS NULL THEN
            RAISE_APPLICATION_ERROR(-20011, 'Erro: ID da competência é obrigatório.');
        END IF;
        
        IF p_nivel_proficiencia IS NULL OR p_nivel_proficiencia < 1 OR p_nivel_proficiencia > 10 THEN
            RAISE_APPLICATION_ERROR(-20012, 'Erro: Nível de proficiência deve estar entre 1 e 10.');
        END IF;
        
        SELECT SEQ_USUARIO_COMPETENCIA.NEXTVAL INTO p_id_usuario_competencia FROM DUAL;
        
        INSERT INTO USUARIO_COMPETENCIA (
            ID_USUARIO_COMPETENCIA, ID_USUARIO, ID_COMPETENCIA,
            NIVEL_PROFICIENCIA, DATA_AQUISICAO
        ) VALUES (
            p_id_usuario_competencia, p_id_usuario, p_id_competencia,
            p_nivel_proficiencia, SYSDATE
        );
        
        DBMS_OUTPUT.PUT_LINE('Competência associada ao usuário com sucesso!');
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20013, 'Erro: Esta competência já está associada ao usuário.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao associar competência: ' || SQLERRM);
            RAISE;
    END INSERIR_USUARIO_COMPETENCIA;
    
    PROCEDURE INSERIR_HISTORICO_LOGIN(
        p_id_usuario IN NUMBER,
        p_ip_address IN VARCHAR2 DEFAULT NULL,
        p_dispositivo IN VARCHAR2 DEFAULT NULL,
        p_id_login OUT NUMBER
    ) IS
    BEGIN
        IF p_id_usuario IS NULL THEN
            RAISE_APPLICATION_ERROR(-20020, 'Erro: ID do usuário é obrigatório.');
        END IF;
        
        SELECT SEQ_HISTORICO_LOGIN.NEXTVAL INTO p_id_login FROM DUAL;
        
        INSERT INTO HISTORICO_LOGIN (
            ID_LOGIN, ID_USUARIO, DATA_LOGIN, IP_ADDRESS, DISPOSITIVO
        ) VALUES (
            p_id_login, p_id_usuario, SYSDATE, p_ip_address, p_dispositivo
        );
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao registrar login: ' || SQLERRM);
            RAISE;
    END INSERIR_HISTORICO_LOGIN;
    
    FUNCTION VALIDAR_EMAIL(p_email IN VARCHAR2) RETURN BOOLEAN IS
    BEGIN
        -- Validação de e-mail usando REGEXP
        -- Formato: usuario@dominio.com ou usuario@dominio.com.br
        IF p_email IS NULL THEN
            RETURN FALSE;
        END IF;
        
        IF REGEXP_LIKE(p_email, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$') THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RETURN FALSE;
    END VALIDAR_EMAIL;
    
    FUNCTION VALIDAR_CPF(p_cpf IN VARCHAR2) RETURN BOOLEAN IS
    BEGIN
        -- Validação de CPF usando REGEXP
        -- Formato: XXX.XXX.XXX-XX
        IF p_cpf IS NULL THEN
            RETURN FALSE;
        END IF;
        
        IF REGEXP_LIKE(p_cpf, '^\d{3}\.\d{3}\.\d{3}-\d{2}$') THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RETURN FALSE;
    END VALIDAR_CPF;
    
END PKG_USUARIO;
/

-- =====================================================
-- PACKAGE: PKG_VAGA
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_VAGA AS
    
    PROCEDURE INSERIR_VAGA(
        p_titulo IN VARCHAR2,
        p_descricao IN CLOB,
        p_empresa IN VARCHAR2,
        p_salario_min IN NUMBER DEFAULT NULL,
        p_salario_max IN NUMBER DEFAULT NULL,
        p_modalidade IN VARCHAR2,
        p_id_usuario_criador IN NUMBER,
        p_id_vaga OUT NUMBER
    );
    
    PROCEDURE INSERIR_VAGA_COMPETENCIA(
        p_id_vaga IN NUMBER,
        p_id_competencia IN NUMBER,
        p_obrigatoria IN VARCHAR2 DEFAULT 'S',
        p_peso IN NUMBER DEFAULT 5,
        p_id_vaga_competencia OUT NUMBER
    );
    
    PROCEDURE INSERIR_CANDIDATURA(
        p_id_usuario IN NUMBER,
        p_id_vaga IN NUMBER,
        p_id_candidatura OUT NUMBER
    );
    
END PKG_VAGA;
/

CREATE OR REPLACE PACKAGE BODY PKG_VAGA AS
    
    PROCEDURE INSERIR_VAGA(
        p_titulo IN VARCHAR2,
        p_descricao IN CLOB,
        p_empresa IN VARCHAR2,
        p_salario_min IN NUMBER DEFAULT NULL,
        p_salario_max IN NUMBER DEFAULT NULL,
        p_modalidade IN VARCHAR2,
        p_id_usuario_criador IN NUMBER,
        p_id_vaga OUT NUMBER
    ) IS
    BEGIN
        IF p_titulo IS NULL OR LENGTH(TRIM(p_titulo)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20101, 'Erro: Título da vaga é obrigatório.');
        END IF;
        
        IF p_empresa IS NULL OR LENGTH(TRIM(p_empresa)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20102, 'Erro: Nome da empresa é obrigatório.');
        END IF;
        
        IF p_modalidade NOT IN ('PRESENCIAL', 'REMOTO', 'HIBRIDO') THEN
            RAISE_APPLICATION_ERROR(-20103, 'Erro: Modalidade inválida. Use: PRESENCIAL, REMOTO ou HIBRIDO.');
        END IF;
        
        IF p_salario_min IS NOT NULL AND p_salario_max IS NOT NULL AND p_salario_min > p_salario_max THEN
            RAISE_APPLICATION_ERROR(-20104, 'Erro: Salário mínimo não pode ser maior que salário máximo.');
        END IF;
        
        SELECT SEQ_VAGA.NEXTVAL INTO p_id_vaga FROM DUAL;
        
        INSERT INTO VAGA (
            ID_VAGA, TITULO, DESCRICAO, EMPRESA, SALARIO_MIN, SALARIO_MAX,
            MODALIDADE, DATA_PUBLICACAO, STATUS, ID_USUARIO_CRIADOR
        ) VALUES (
            p_id_vaga, p_titulo, p_descricao, p_empresa, p_salario_min, p_salario_max,
            p_modalidade, SYSDATE, 'ABERTA', p_id_usuario_criador
        );
        
        DBMS_OUTPUT.PUT_LINE('Vaga inserida com sucesso! ID: ' || p_id_vaga);
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao inserir vaga: ' || SQLERRM);
            RAISE;
    END INSERIR_VAGA;
    
    PROCEDURE INSERIR_VAGA_COMPETENCIA(
        p_id_vaga IN NUMBER,
        p_id_competencia IN NUMBER,
        p_obrigatoria IN VARCHAR2 DEFAULT 'S',
        p_peso IN NUMBER DEFAULT 5,
        p_id_vaga_competencia OUT NUMBER
    ) IS
    BEGIN
        IF p_id_vaga IS NULL THEN
            RAISE_APPLICATION_ERROR(-20110, 'Erro: ID da vaga é obrigatório.');
        END IF;
        
        IF p_id_competencia IS NULL THEN
            RAISE_APPLICATION_ERROR(-20111, 'Erro: ID da competência é obrigatório.');
        END IF;
        
        SELECT SEQ_VAGA_COMPETENCIA.NEXTVAL INTO p_id_vaga_competencia FROM DUAL;
        
        INSERT INTO VAGA_COMPETENCIA (
            ID_VAGA_COMPETENCIA, ID_VAGA, ID_COMPETENCIA, OBRIGATORIA, PESO
        ) VALUES (
            p_id_vaga_competencia, p_id_vaga, p_id_competencia, p_obrigatoria, p_peso
        );
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20112, 'Erro: Esta competência já está associada à vaga.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao associar competência à vaga: ' || SQLERRM);
            RAISE;
    END INSERIR_VAGA_COMPETENCIA;
    
    PROCEDURE INSERIR_CANDIDATURA(
        p_id_usuario IN NUMBER,
        p_id_vaga IN NUMBER,
        p_id_candidatura OUT NUMBER
    ) IS
    BEGIN
        IF p_id_usuario IS NULL THEN
            RAISE_APPLICATION_ERROR(-20120, 'Erro: ID do usuário é obrigatório.');
        END IF;
        
        IF p_id_vaga IS NULL THEN
            RAISE_APPLICATION_ERROR(-20121, 'Erro: ID da vaga é obrigatório.');
        END IF;
        
        SELECT SEQ_CANDIDATURA.NEXTVAL INTO p_id_candidatura FROM DUAL;
        
        INSERT INTO CANDIDATURA (
            ID_CANDIDATURA, ID_USUARIO, ID_VAGA, DATA_CANDIDATURA, STATUS
        ) VALUES (
            p_id_candidatura, p_id_usuario, p_id_vaga, SYSDATE, 'PENDENTE'
        );
        
        DBMS_OUTPUT.PUT_LINE('Candidatura registrada com sucesso! ID: ' || p_id_candidatura);
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20122, 'Erro: Usuário já se candidatou a esta vaga.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao registrar candidatura: ' || SQLERRM);
            RAISE;
    END INSERIR_CANDIDATURA;
    
END PKG_VAGA;
/

-- =====================================================
-- PACKAGE: PKG_COMPETENCIA
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_COMPETENCIA AS
    
    PROCEDURE INSERIR_COMPETENCIA(
        p_nome IN VARCHAR2,
        p_categoria IN VARCHAR2,
        p_descricao IN CLOB DEFAULT NULL,
        p_nivel_dificuldade IN VARCHAR2,
        p_id_competencia OUT NUMBER
    );
    
END PKG_COMPETENCIA;
/

CREATE OR REPLACE PACKAGE BODY PKG_COMPETENCIA AS
    
    PROCEDURE INSERIR_COMPETENCIA(
        p_nome IN VARCHAR2,
        p_categoria IN VARCHAR2,
        p_descricao IN CLOB DEFAULT NULL,
        p_nivel_dificuldade IN VARCHAR2,
        p_id_competencia OUT NUMBER
    ) IS
    BEGIN
        IF p_nome IS NULL OR LENGTH(TRIM(p_nome)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20201, 'Erro: Nome da competência é obrigatório.');
        END IF;
        
        IF p_categoria NOT IN ('TECNICA', 'SOFT_SKILL', 'EMERGENTE') THEN
            RAISE_APPLICATION_ERROR(-20202, 'Erro: Categoria inválida. Use: TECNICA, SOFT_SKILL ou EMERGENTE.');
        END IF;
        
        IF p_nivel_dificuldade NOT IN ('BASICO', 'INTERMEDIARIO', 'AVANCADO') THEN
            RAISE_APPLICATION_ERROR(-20203, 'Erro: Nível de dificuldade inválido. Use: BASICO, INTERMEDIARIO ou AVANCADO.');
        END IF;
        
        SELECT SEQ_COMPETENCIA.NEXTVAL INTO p_id_competencia FROM DUAL;
        
        INSERT INTO COMPETENCIA (
            ID_COMPETENCIA, NOME, CATEGORIA, DESCRICAO, NIVEL_DIFICULDADE
        ) VALUES (
            p_id_competencia, p_nome, p_categoria, p_descricao, p_nivel_dificuldade
        );
        
        DBMS_OUTPUT.PUT_LINE('Competência inserida com sucesso! ID: ' || p_id_competencia);
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20204, 'Erro: Competência com este nome já existe.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao inserir competência: ' || SQLERRM);
            RAISE;
    END INSERIR_COMPETENCIA;
    
END PKG_COMPETENCIA;
/

-- =====================================================
-- PACKAGE: PKG_CURSO
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_CURSO AS
    
    PROCEDURE INSERIR_CURSO(
        p_nome IN VARCHAR2,
        p_descricao IN CLOB,
        p_instituicao IN VARCHAR2,
        p_carga_horaria IN NUMBER,
        p_modalidade IN VARCHAR2,
        p_valor IN NUMBER DEFAULT NULL,
        p_data_inicio IN DATE DEFAULT NULL,
        p_data_fim IN DATE DEFAULT NULL,
        p_id_curso OUT NUMBER
    );
    
    PROCEDURE INSERIR_CURSO_COMPETENCIA(
        p_id_curso IN NUMBER,
        p_id_competencia IN NUMBER,
        p_id_curso_competencia OUT NUMBER
    );
    
    PROCEDURE INSERIR_USUARIO_CURSO(
        p_id_usuario IN NUMBER,
        p_id_curso IN NUMBER,
        p_data_inicio IN DATE DEFAULT NULL,
        p_data_conclusao IN DATE DEFAULT NULL,
        p_nota_final IN NUMBER DEFAULT NULL,
        p_certificado IN VARCHAR2 DEFAULT 'N',
        p_id_usuario_curso OUT NUMBER
    );
    
END PKG_CURSO;
/

CREATE OR REPLACE PACKAGE BODY PKG_CURSO AS
    
    PROCEDURE INSERIR_CURSO(
        p_nome IN VARCHAR2,
        p_descricao IN CLOB,
        p_instituicao IN VARCHAR2,
        p_carga_horaria IN NUMBER,
        p_modalidade IN VARCHAR2,
        p_valor IN NUMBER DEFAULT NULL,
        p_data_inicio IN DATE DEFAULT NULL,
        p_data_fim IN DATE DEFAULT NULL,
        p_id_curso OUT NUMBER
    ) IS
    BEGIN
        IF p_nome IS NULL OR LENGTH(TRIM(p_nome)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20301, 'Erro: Nome do curso é obrigatório.');
        END IF;
        
        IF p_instituicao IS NULL OR LENGTH(TRIM(p_instituicao)) = 0 THEN
            RAISE_APPLICATION_ERROR(-20302, 'Erro: Nome da instituição é obrigatório.');
        END IF;
        
        IF p_carga_horaria IS NULL OR p_carga_horaria <= 0 THEN
            RAISE_APPLICATION_ERROR(-20303, 'Erro: Carga horária deve ser maior que zero.');
        END IF;
        
        IF p_modalidade NOT IN ('ONLINE', 'PRESENCIAL', 'HIBRIDO') THEN
            RAISE_APPLICATION_ERROR(-20304, 'Erro: Modalidade inválida. Use: ONLINE, PRESENCIAL ou HIBRIDO.');
        END IF;
        
        IF p_data_inicio IS NOT NULL AND p_data_fim IS NOT NULL AND p_data_inicio > p_data_fim THEN
            RAISE_APPLICATION_ERROR(-20305, 'Erro: Data de início não pode ser posterior à data de fim.');
        END IF;
        
        SELECT SEQ_CURSO.NEXTVAL INTO p_id_curso FROM DUAL;
        
        INSERT INTO CURSO (
            ID_CURSO, NOME, DESCRICAO, INSTITUICAO, CARGA_HORARIA,
            MODALIDADE, VALOR, DATA_INICIO, DATA_FIM, STATUS
        ) VALUES (
            p_id_curso, p_nome, p_descricao, p_instituicao, p_carga_horaria,
            p_modalidade, p_valor, p_data_inicio, p_data_fim, 'ABERTO'
        );
        
        DBMS_OUTPUT.PUT_LINE('Curso inserido com sucesso! ID: ' || p_id_curso);
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao inserir curso: ' || SQLERRM);
            RAISE;
    END INSERIR_CURSO;
    
    PROCEDURE INSERIR_CURSO_COMPETENCIA(
        p_id_curso IN NUMBER,
        p_id_competencia IN NUMBER,
        p_id_curso_competencia OUT NUMBER
    ) IS
    BEGIN
        IF p_id_curso IS NULL THEN
            RAISE_APPLICATION_ERROR(-20310, 'Erro: ID do curso é obrigatório.');
        END IF;
        
        IF p_id_competencia IS NULL THEN
            RAISE_APPLICATION_ERROR(-20311, 'Erro: ID da competência é obrigatório.');
        END IF;
        
        SELECT SEQ_CURSO_COMPETENCIA.NEXTVAL INTO p_id_curso_competencia FROM DUAL;
        
        INSERT INTO CURSO_COMPETENCIA (
            ID_CURSO_COMPETENCIA, ID_CURSO, ID_COMPETENCIA
        ) VALUES (
            p_id_curso_competencia, p_id_curso, p_id_competencia
        );
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20312, 'Erro: Esta competência já está associada ao curso.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao associar competência ao curso: ' || SQLERRM);
            RAISE;
    END INSERIR_CURSO_COMPETENCIA;
    
    PROCEDURE INSERIR_USUARIO_CURSO(
        p_id_usuario IN NUMBER,
        p_id_curso IN NUMBER,
        p_data_inicio IN DATE DEFAULT NULL,
        p_data_conclusao IN DATE DEFAULT NULL,
        p_nota_final IN NUMBER DEFAULT NULL,
        p_certificado IN VARCHAR2 DEFAULT 'N',
        p_id_usuario_curso OUT NUMBER
    ) IS
    BEGIN
        IF p_id_usuario IS NULL THEN
            RAISE_APPLICATION_ERROR(-20320, 'Erro: ID do usuário é obrigatório.');
        END IF;
        
        IF p_id_curso IS NULL THEN
            RAISE_APPLICATION_ERROR(-20321, 'Erro: ID do curso é obrigatório.');
        END IF;
        
        SELECT SEQ_USUARIO_CURSO.NEXTVAL INTO p_id_usuario_curso FROM DUAL;
        
        INSERT INTO USUARIO_CURSO (
            ID_USUARIO_CURSO, ID_USUARIO, ID_CURSO,
            DATA_INICIO, DATA_CONCLUSAO, NOTA_FINAL, CERTIFICADO
        ) VALUES (
            p_id_usuario_curso, p_id_usuario, p_id_curso,
            NVL(p_data_inicio, SYSDATE), p_data_conclusao, p_nota_final, p_certificado
        );
        
        DBMS_OUTPUT.PUT_LINE('Usuário inscrito no curso com sucesso!');
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao inscrever usuário no curso: ' || SQLERRM);
            RAISE;
    END INSERIR_USUARIO_CURSO;
    
END PKG_CURSO;
/

-- =====================================================
-- PACKAGE: PKG_RELATORIO
-- Função 1: Conversão Manual para JSON
-- Função 2: Validação e Cálculos com REGEXP
-- Procedure: Exportar Dataset em JSON
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_RELATORIO AS
    
    -- Função 1: Conversão Manual para JSON (sem built-ins)
    FUNCTION CONVERTER_USUARIO_JSON(p_id_usuario IN NUMBER) RETURN CLOB;
    
    -- Função 2: Validação e Cálculo de Compatibilidade
    FUNCTION CALCULAR_COMPATIBILIDADE_VAGA(
        p_id_usuario IN NUMBER,
        p_id_vaga IN NUMBER
    ) RETURN CLOB;
    
    -- Procedure: Exportar Dataset Completo em JSON
    PROCEDURE EXPORTAR_DATASET_JSON(p_resultado OUT CLOB);
    
END PKG_RELATORIO;
/

CREATE OR REPLACE PACKAGE BODY PKG_RELATORIO AS
    
    -- Função 1: Conversão Manual para JSON
    FUNCTION CONVERTER_USUARIO_JSON(p_id_usuario IN NUMBER) RETURN CLOB IS
        v_json CLOB := '';
        v_nome VARCHAR2(200);
        v_profissao VARCHAR2(200);
        v_email VARCHAR2(200);
        v_competencias CLOB := '';
        v_cursos CLOB := '';
        v_has_competencias BOOLEAN := FALSE;
        v_has_cursos BOOLEAN := FALSE;
        v_count NUMBER := 0;
    BEGIN
        -- Tratamento de exceções
        BEGIN
            -- Buscar dados do usuário
            SELECT NOME, PROFISSAO_ATUAL, EMAIL
            INTO v_nome, v_profissao, v_email
            FROM USUARIO
            WHERE ID_USUARIO = p_id_usuario;
            
            IF v_nome IS NULL THEN
                RAISE_APPLICATION_ERROR(-20401, 'Exceção: Usuário não encontrado no sistema.');
            END IF;
            
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Usuário com ID ' || p_id_usuario || ' não existe.');
                RETURN '{"erro": "Usuário não encontrado", "id_usuario": ' || p_id_usuario || '}';
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Erro ao buscar dados do usuário - ' || SQLERRM);
                RETURN '{"erro": "Erro ao processar dados do usuário", "mensagem": "' || SQLERRM || '"}';
        END;
        
        -- Construir JSON manualmente - início
        v_json := '{' || CHR(10);
        v_json := v_json || '  "usuario": "' || REPLACE(v_nome, '"', '\"') || '",' || CHR(10);
        v_json := v_json || '  "profissao": "' || NVL(REPLACE(v_profissao, '"', '\"'), 'Não informado') || '",' || CHR(10);
        v_json := v_json || '  "email": "' || REPLACE(v_email, '"', '\"') || '",' || CHR(10);
        
        -- Buscar competências
        BEGIN
            FOR comp IN (
                SELECT c.NOME
                FROM COMPETENCIA c
                INNER JOIN USUARIO_COMPETENCIA uc ON c.ID_COMPETENCIA = uc.ID_COMPETENCIA
                WHERE uc.ID_USUARIO = p_id_usuario
                ORDER BY c.NOME
            ) LOOP
                IF v_has_competencias THEN
                    v_competencias := v_competencias || ',' || CHR(10) || '    ';
                ELSE
                    v_competencias := v_competencias || CHR(10) || '    ';
                    v_has_competencias := TRUE;
                END IF;
                v_competencias := v_competencias || '"' || REPLACE(comp.NOME, '"', '\"') || '"';
            END LOOP;
            
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Erro ao buscar competências - ' || SQLERRM);
                v_competencias := '';
        END;
        
        -- Adicionar competências ao JSON
        v_json := v_json || '  "competencias": [';
        IF v_has_competencias THEN
            v_json := v_json || v_competencias || CHR(10) || '  ],' || CHR(10);
        ELSE
            v_json := v_json || CHR(10) || '  ],' || CHR(10);
        END IF;
        
        -- Buscar cursos recomendados/completados
        BEGIN
            FOR curso IN (
                SELECT DISTINCT c.NOME
                FROM CURSO c
                INNER JOIN USUARIO_CURSO uc ON c.ID_CURSO = uc.ID_CURSO
                WHERE uc.ID_USUARIO = p_id_usuario
                ORDER BY c.NOME
            ) LOOP
                IF v_has_cursos THEN
                    v_cursos := v_cursos || ',' || CHR(10) || '    ';
                ELSE
                    v_cursos := v_cursos || CHR(10) || '    ';
                    v_has_cursos := TRUE;
                END IF;
                v_cursos := v_cursos || '"' || REPLACE(curso.NOME, '"', '\"') || '"';
            END LOOP;
            
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Erro ao buscar cursos - ' || SQLERRM);
                v_cursos := '';
        END;
        
        -- Adicionar cursos ao JSON
        v_json := v_json || '  "cursos_recomendados": [';
        IF v_has_cursos THEN
            v_json := v_json || v_cursos || CHR(10) || '  ]' || CHR(10);
        ELSE
            v_json := v_json || CHR(10) || '  ]' || CHR(10);
        END IF;
        
        -- Fechar JSON
        v_json := v_json || '}';
        
        RETURN v_json;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Exceção geral capturada: ' || SQLERRM);
            RETURN '{"erro": "Erro inesperado ao gerar JSON", "mensagem": "' || SQLERRM || '"}';
    END CONVERTER_USUARIO_JSON;
    
    -- Função 2: Validação e Cálculo de Compatibilidade
    FUNCTION CALCULAR_COMPATIBILIDADE_VAGA(
        p_id_usuario IN NUMBER,
        p_id_vaga IN NUMBER
    ) RETURN CLOB IS
        v_json CLOB := '';
        v_nome_usuario VARCHAR2(200);
        v_titulo_vaga VARCHAR2(200);
        v_score NUMBER := 0;
        v_total_peso NUMBER := 0;
        v_peso_obtido NUMBER := 0;
        v_competencias_obrigatorias NUMBER := 0;
        v_competencias_obrigatorias_atendidas NUMBER := 0;
        v_resultado VARCHAR2(50);
        v_email_usuario VARCHAR2(200);
        v_codigo_usuario VARCHAR2(50);
    BEGIN
        -- Validação 1: Verificar se usuário existe e validar e-mail
        BEGIN
            SELECT NOME, EMAIL, TO_CHAR(ID_USUARIO)
            INTO v_nome_usuario, v_email_usuario, v_codigo_usuario
            FROM USUARIO
            WHERE ID_USUARIO = p_id_usuario;
            
            -- Validar e-mail usando REGEXP
            IF NOT REGEXP_LIKE(v_email_usuario, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$') THEN
                RAISE_APPLICATION_ERROR(-20410, 'Exceção: E-mail do usuário inválido. Formato esperado: usuario@dominio.com');
            END IF;
            
            -- Validar código de usuário (deve ser numérico)
            IF NOT REGEXP_LIKE(v_codigo_usuario, '^\d+$') THEN
                RAISE_APPLICATION_ERROR(-20411, 'Exceção: Código de usuário inválido. Deve conter apenas números.');
            END IF;
            
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Usuário não encontrado.');
                RETURN '{"erro": "Usuário não encontrado", "id_usuario": ' || p_id_usuario || '}';
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada na validação do usuário: ' || SQLERRM);
                RETURN '{"erro": "Erro na validação do usuário", "mensagem": "' || SQLERRM || '"}';
        END;
        
        -- Validação 2: Verificar se vaga existe
        BEGIN
            SELECT TITULO
            INTO v_titulo_vaga
            FROM VAGA
            WHERE ID_VAGA = p_id_vaga;
            
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada: Vaga não encontrada.');
                RETURN '{"erro": "Vaga não encontrada", "id_vaga": ' || p_id_vaga || '}';
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada na validação da vaga: ' || SQLERRM);
                RETURN '{"erro": "Erro na validação da vaga", "mensagem": "' || SQLERRM || '"}';
        END;
        
        -- Calcular compatibilidade
        BEGIN
            -- Contar competências obrigatórias da vaga
            SELECT COUNT(*)
            INTO v_competencias_obrigatorias
            FROM VAGA_COMPETENCIA
            WHERE ID_VAGA = p_id_vaga
            AND OBRIGATORIA = 'S';
            
            -- Contar competências obrigatórias que o usuário possui
            SELECT COUNT(*)
            INTO v_competencias_obrigatorias_atendidas
            FROM VAGA_COMPETENCIA vc
            INNER JOIN USUARIO_COMPETENCIA uc ON vc.ID_COMPETENCIA = uc.ID_COMPETENCIA
            WHERE vc.ID_VAGA = p_id_vaga
            AND vc.OBRIGATORIA = 'S'
            AND uc.ID_USUARIO = p_id_usuario;
            
            -- Calcular peso total e peso obtido
            SELECT NVL(SUM(PESO), 0), NVL(SUM(CASE WHEN uc.ID_USUARIO IS NOT NULL THEN vc.PESO ELSE 0 END), 0)
            INTO v_total_peso, v_peso_obtido
            FROM VAGA_COMPETENCIA vc
            LEFT JOIN USUARIO_COMPETENCIA uc ON vc.ID_COMPETENCIA = uc.ID_COMPETENCIA AND uc.ID_USUARIO = p_id_usuario
            WHERE vc.ID_VAGA = p_id_vaga;
            
            -- Calcular score
            IF v_total_peso > 0 THEN
                v_score := (v_peso_obtido / v_total_peso) * 100;
            ELSE
                v_score := 0;
            END IF;
            
            -- Penalizar se faltam competências obrigatórias
            IF v_competencias_obrigatorias > 0 THEN
                v_score := v_score * (v_competencias_obrigatorias_atendidas / v_competencias_obrigatorias);
            END IF;
            
            -- Arredondar
            v_score := ROUND(v_score, 2);
            
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Exceção capturada no cálculo: ' || SQLERRM);
                v_score := 0;
        END;
        
        -- Determinar resultado
        IF v_score >= 80 THEN
            v_resultado := 'Alta aderência';
        ELSIF v_score >= 50 THEN
            v_resultado := 'Média aderência';
        ELSE
            v_resultado := 'Baixa aderência';
        END IF;
        
        -- Construir JSON manualmente
        v_json := '{' || CHR(10);
        v_json := v_json || '  "usuario": "' || REPLACE(v_nome_usuario, '"', '\"') || '",' || CHR(10);
        v_json := v_json || '  "vaga": "' || REPLACE(v_titulo_vaga, '"', '\"') || '",' || CHR(10);
        v_json := v_json || '  "score_compatibilidade": ' || v_score || ',' || CHR(10);
        v_json := v_json || '  "resultado": "' || v_resultado || '",' || CHR(10);
        v_json := v_json || '  "competencias_obrigatorias": ' || v_competencias_obrigatorias || ',' || CHR(10);
        v_json := v_json || '  "competencias_atendidas": ' || v_competencias_obrigatorias_atendidas || CHR(10);
        v_json := v_json || '}';
        
        RETURN v_json;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Exceção geral capturada: ' || SQLERRM);
            RETURN '{"erro": "Erro inesperado ao calcular compatibilidade", "mensagem": "' || SQLERRM || '"}';
    END CALCULAR_COMPATIBILIDADE_VAGA;
    
    -- Procedure: Exportar Dataset Completo em JSON
    PROCEDURE EXPORTAR_DATASET_JSON(p_resultado OUT CLOB) IS
        v_json CLOB := '';
        v_count NUMBER := 0;
    BEGIN
        v_json := '{' || CHR(10);
        v_json := v_json || '  "dataset": "O Futuro do Trabalho",' || CHR(10);
        v_json := v_json || '  "data_exportacao": "' || TO_CHAR(SYSDATE, 'YYYY-MM-DD HH24:MI:SS') || '",' || CHR(10);
        
        -- Usuários
        v_json := v_json || '  "usuarios": [' || CHR(10);
        v_count := 0;
        FOR u IN (SELECT * FROM USUARIO ORDER BY ID_USUARIO) LOOP
            IF v_count > 0 THEN
                v_json := v_json || ',' || CHR(10);
            END IF;
            v_json := v_json || '    {' || CHR(10);
            v_json := v_json || '      "id": ' || u.ID_USUARIO || ',' || CHR(10);
            v_json := v_json || '      "nome": "' || REPLACE(u.NOME, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "email": "' || REPLACE(u.EMAIL, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "profissao": "' || NVL(REPLACE(u.PROFISSAO_ATUAL, '"', '\"'), '') || '",' || CHR(10);
            v_json := v_json || '      "cidade": "' || NVL(REPLACE(u.CIDADE, '"', '\"'), '') || '",' || CHR(10);
            v_json := v_json || '      "estado": "' || NVL(u.ESTADO, '') || '",' || CHR(10);
            v_json := v_json || '      "status": "' || u.STATUS || '"' || CHR(10);
            v_json := v_json || '    }';
            v_count := v_count + 1;
        END LOOP;
        v_json := v_json || CHR(10) || '  ],' || CHR(10);
        
        -- Vagas
        v_json := v_json || '  "vagas": [' || CHR(10);
        v_count := 0;
        FOR v IN (SELECT * FROM VAGA ORDER BY ID_VAGA) LOOP
            IF v_count > 0 THEN
                v_json := v_json || ',' || CHR(10);
            END IF;
            v_json := v_json || '    {' || CHR(10);
            v_json := v_json || '      "id": ' || v.ID_VAGA || ',' || CHR(10);
            v_json := v_json || '      "titulo": "' || REPLACE(v.TITULO, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "empresa": "' || REPLACE(v.EMPRESA, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "modalidade": "' || v.MODALIDADE || '",' || CHR(10);
            v_json := v_json || '      "salario_min": ' || NVL(v.SALARIO_MIN, 0) || ',' || CHR(10);
            v_json := v_json || '      "salario_max": ' || NVL(v.SALARIO_MAX, 0) || ',' || CHR(10);
            v_json := v_json || '      "status": "' || v.STATUS || '"' || CHR(10);
            v_json := v_json || '    }';
            v_count := v_count + 1;
        END LOOP;
        v_json := v_json || CHR(10) || '  ],' || CHR(10);
        
        -- Competências
        v_json := v_json || '  "competencias": [' || CHR(10);
        v_count := 0;
        FOR c IN (SELECT * FROM COMPETENCIA ORDER BY ID_COMPETENCIA) LOOP
            IF v_count > 0 THEN
                v_json := v_json || ',' || CHR(10);
            END IF;
            v_json := v_json || '    {' || CHR(10);
            v_json := v_json || '      "id": ' || c.ID_COMPETENCIA || ',' || CHR(10);
            v_json := v_json || '      "nome": "' || REPLACE(c.NOME, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "categoria": "' || c.CATEGORIA || '",' || CHR(10);
            v_json := v_json || '      "nivel_dificuldade": "' || c.NIVEL_DIFICULDADE || '"' || CHR(10);
            v_json := v_json || '    }';
            v_count := v_count + 1;
        END LOOP;
        v_json := v_json || CHR(10) || '  ],' || CHR(10);
        
        -- Cursos
        v_json := v_json || '  "cursos": [' || CHR(10);
        v_count := 0;
        FOR cur IN (SELECT * FROM CURSO ORDER BY ID_CURSO) LOOP
            IF v_count > 0 THEN
                v_json := v_json || ',' || CHR(10);
            END IF;
            v_json := v_json || '    {' || CHR(10);
            v_json := v_json || '      "id": ' || cur.ID_CURSO || ',' || CHR(10);
            v_json := v_json || '      "nome": "' || REPLACE(cur.NOME, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "instituicao": "' || REPLACE(cur.INSTITUICAO, '"', '\"') || '",' || CHR(10);
            v_json := v_json || '      "carga_horaria": ' || cur.CARGA_HORARIA || ',' || CHR(10);
            v_json := v_json || '      "modalidade": "' || cur.MODALIDADE || '",' || CHR(10);
            v_json := v_json || '      "valor": ' || NVL(cur.VALOR, 0) || ',' || CHR(10);
            v_json := v_json || '      "status": "' || cur.STATUS || '"' || CHR(10);
            v_json := v_json || '    }';
            v_count := v_count + 1;
        END LOOP;
        v_json := v_json || CHR(10) || '  ]' || CHR(10);
        
        v_json := v_json || '}';
        
        p_resultado := v_json;
        
        DBMS_OUTPUT.PUT_LINE('Dataset exportado com sucesso!');
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao exportar dataset: ' || SQLERRM);
            p_resultado := '{"erro": "Erro ao exportar dataset", "mensagem": "' || SQLERRM || '"}';
            RAISE;
    END EXPORTAR_DATASET_JSON;
    
END PKG_RELATORIO;
/

-- =====================================================
-- PACKAGE: PKG_AUDITORIA
-- =====================================================

CREATE OR REPLACE PACKAGE PKG_AUDITORIA AS
    
    PROCEDURE REGISTRAR_AUDITORIA(
        p_tabela_afetada IN VARCHAR2,
        p_operacao IN VARCHAR2,
        p_id_registro IN NUMBER,
        p_dados_antigos IN CLOB DEFAULT NULL,
        p_dados_novos IN CLOB DEFAULT NULL,
        p_id_usuario IN NUMBER DEFAULT NULL,
        p_ip_address IN VARCHAR2 DEFAULT NULL
    );
    
END PKG_AUDITORIA;
/

CREATE OR REPLACE PACKAGE BODY PKG_AUDITORIA AS
    
    PROCEDURE REGISTRAR_AUDITORIA(
        p_tabela_afetada IN VARCHAR2,
        p_operacao IN VARCHAR2,
        p_id_registro IN NUMBER,
        p_dados_antigos IN CLOB DEFAULT NULL,
        p_dados_novos IN CLOB DEFAULT NULL,
        p_id_usuario IN NUMBER DEFAULT NULL,
        p_ip_address IN VARCHAR2 DEFAULT NULL
    ) IS
        v_id_auditoria NUMBER;
    BEGIN
        SELECT SEQ_AUDITORIA.NEXTVAL INTO v_id_auditoria FROM DUAL;
        
        INSERT INTO AUDITORIA (
            ID_AUDITORIA, TABELA_AFETADA, OPERACAO, ID_REGISTRO,
            DADOS_ANTIGOS, DADOS_NOVOS, ID_USUARIO, DATA_OPERACAO, IP_ADDRESS
        ) VALUES (
            v_id_auditoria, p_tabela_afetada, p_operacao, p_id_registro,
            p_dados_antigos, p_dados_novos, p_id_usuario, SYSDATE, p_ip_address
        );
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao registrar auditoria: ' || SQLERRM);
            -- Não propagar erro para não interromper operação principal
    END REGISTRAR_AUDITORIA;
    
END PKG_AUDITORIA;
/

COMMIT;

