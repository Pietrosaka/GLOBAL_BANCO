-- =====================================================
-- TRIGGERS DE AUDITORIA
-- TEMA: O FUTURO DO TRABALHO
-- =====================================================

-- =====================================================
-- TRIGGER: AUDITORIA_USUARIO
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_USUARIO
AFTER INSERT OR UPDATE OR DELETE ON USUARIO
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '",' ||
            '"email": "' || REPLACE(:NEW.EMAIL, '"', '\"') || '",' ||
            '"cpf": "' || :NEW.CPF || '",' ||
            '"profissao": "' || NVL(REPLACE(:NEW.PROFISSAO_ATUAL, '"', '\"'), '') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO', v_operacao, :NEW.ID_USUARIO,
            NULL, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"id_usuario": ' || :OLD.ID_USUARIO || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '",' ||
            '"email": "' || REPLACE(:OLD.EMAIL, '"', '\"') || '",' ||
            '"status": "' || :OLD.STATUS || '"' ||
            '}';
        v_dados_novos := '{' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '",' ||
            '"email": "' || REPLACE(:NEW.EMAIL, '"', '\"') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO', v_operacao, :NEW.ID_USUARIO,
            v_dados_antigos, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_usuario": ' || :OLD.ID_USUARIO || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '",' ||
            '"email": "' || REPLACE(:OLD.EMAIL, '"', '\"') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO', v_operacao, :OLD.ID_USUARIO,
            v_dados_antigos, NULL, :OLD.ID_USUARIO
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_VAGA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_VAGA
AFTER INSERT OR UPDATE OR DELETE ON VAGA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_vaga": ' || :NEW.ID_VAGA || ',' ||
            '"titulo": "' || REPLACE(:NEW.TITULO, '"', '\"') || '",' ||
            '"empresa": "' || REPLACE(:NEW.EMPRESA, '"', '\"') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA', v_operacao, :NEW.ID_VAGA,
            NULL, v_dados_novos, :NEW.ID_USUARIO_CRIADOR
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"id_vaga": ' || :OLD.ID_VAGA || ',' ||
            '"titulo": "' || REPLACE(:OLD.TITULO, '"', '\"') || '",' ||
            '"status": "' || :OLD.STATUS || '"' ||
            '}';
        v_dados_novos := '{' ||
            '"id_vaga": ' || :NEW.ID_VAGA || ',' ||
            '"titulo": "' || REPLACE(:NEW.TITULO, '"', '\"') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA', v_operacao, :NEW.ID_VAGA,
            v_dados_antigos, v_dados_novos, :NEW.ID_USUARIO_CRIADOR
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_vaga": ' || :OLD.ID_VAGA || ',' ||
            '"titulo": "' || REPLACE(:OLD.TITULO, '"', '\"') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA', v_operacao, :OLD.ID_VAGA,
            v_dados_antigos, NULL, :OLD.ID_USUARIO_CRIADOR
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_COMPETENCIA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_COMPETENCIA
AFTER INSERT OR UPDATE OR DELETE ON COMPETENCIA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_competencia": ' || :NEW.ID_COMPETENCIA || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '",' ||
            '"categoria": "' || :NEW.CATEGORIA || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'COMPETENCIA', v_operacao, :NEW.ID_COMPETENCIA,
            NULL, v_dados_novos, NULL
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"id_competencia": ' || :OLD.ID_COMPETENCIA || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '"' ||
            '}';
        v_dados_novos := '{' ||
            '"id_competencia": ' || :NEW.ID_COMPETENCIA || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'COMPETENCIA', v_operacao, :NEW.ID_COMPETENCIA,
            v_dados_antigos, v_dados_novos, NULL
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_competencia": ' || :OLD.ID_COMPETENCIA || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'COMPETENCIA', v_operacao, :OLD.ID_COMPETENCIA,
            v_dados_antigos, NULL, NULL
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_CURSO
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_CURSO
AFTER INSERT OR UPDATE OR DELETE ON CURSO
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_curso": ' || :NEW.ID_CURSO || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '",' ||
            '"instituicao": "' || REPLACE(:NEW.INSTITUICAO, '"', '\"') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CURSO', v_operacao, :NEW.ID_CURSO,
            NULL, v_dados_novos, NULL
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"id_curso": ' || :OLD.ID_CURSO || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '",' ||
            '"status": "' || :OLD.STATUS || '"' ||
            '}';
        v_dados_novos := '{' ||
            '"id_curso": ' || :NEW.ID_CURSO || ',' ||
            '"nome": "' || REPLACE(:NEW.NOME, '"', '\"') || '",' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CURSO', v_operacao, :NEW.ID_CURSO,
            v_dados_antigos, v_dados_novos, NULL
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_curso": ' || :OLD.ID_CURSO || ',' ||
            '"nome": "' || REPLACE(:OLD.NOME, '"', '\"') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CURSO', v_operacao, :OLD.ID_CURSO,
            v_dados_antigos, NULL, NULL
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_USUARIO_COMPETENCIA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_USUARIO_COMPETENCIA
AFTER INSERT OR UPDATE OR DELETE ON USUARIO_COMPETENCIA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_usuario_competencia": ' || :NEW.ID_USUARIO_COMPETENCIA || ',' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"id_competencia": ' || :NEW.ID_COMPETENCIA || ',' ||
            '"nivel_proficiencia": ' || :NEW.NIVEL_PROFICIENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_COMPETENCIA', v_operacao, :NEW.ID_USUARIO_COMPETENCIA,
            NULL, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"nivel_proficiencia": ' || :OLD.NIVEL_PROFICIENCIA ||
            '}';
        v_dados_novos := '{' ||
            '"nivel_proficiencia": ' || :NEW.NIVEL_PROFICIENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_COMPETENCIA', v_operacao, :NEW.ID_USUARIO_COMPETENCIA,
            v_dados_antigos, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_usuario_competencia": ' || :OLD.ID_USUARIO_COMPETENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_COMPETENCIA', v_operacao, :OLD.ID_USUARIO_COMPETENCIA,
            v_dados_antigos, NULL, :OLD.ID_USUARIO
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_VAGA_COMPETENCIA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_VAGA_COMPETENCIA
AFTER INSERT OR UPDATE OR DELETE ON VAGA_COMPETENCIA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_vaga_competencia": ' || :NEW.ID_VAGA_COMPETENCIA || ',' ||
            '"id_vaga": ' || :NEW.ID_VAGA || ',' ||
            '"id_competencia": ' || :NEW.ID_COMPETENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA_COMPETENCIA', v_operacao, :NEW.ID_VAGA_COMPETENCIA,
            NULL, v_dados_novos, NULL
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"obrigatoria": "' || :OLD.OBRIGATORIA || '",' ||
            '"peso": ' || :OLD.PESO ||
            '}';
        v_dados_novos := '{' ||
            '"obrigatoria": "' || :NEW.OBRIGATORIA || '",' ||
            '"peso": ' || :NEW.PESO ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA_COMPETENCIA', v_operacao, :NEW.ID_VAGA_COMPETENCIA,
            v_dados_antigos, v_dados_novos, NULL
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_vaga_competencia": ' || :OLD.ID_VAGA_COMPETENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'VAGA_COMPETENCIA', v_operacao, :OLD.ID_VAGA_COMPETENCIA,
            v_dados_antigos, NULL, NULL
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_CURSO_COMPETENCIA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_CURSO_COMPETENCIA
AFTER INSERT OR UPDATE OR DELETE ON CURSO_COMPETENCIA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_curso_competencia": ' || :NEW.ID_CURSO_COMPETENCIA || ',' ||
            '"id_curso": ' || :NEW.ID_CURSO || ',' ||
            '"id_competencia": ' || :NEW.ID_COMPETENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CURSO_COMPETENCIA', v_operacao, :NEW.ID_CURSO_COMPETENCIA,
            NULL, v_dados_novos, NULL
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_curso_competencia": ' || :OLD.ID_CURSO_COMPETENCIA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CURSO_COMPETENCIA', v_operacao, :OLD.ID_CURSO_COMPETENCIA,
            v_dados_antigos, NULL, NULL
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_USUARIO_CURSO
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_USUARIO_CURSO
AFTER INSERT OR UPDATE OR DELETE ON USUARIO_CURSO
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_usuario_curso": ' || :NEW.ID_USUARIO_CURSO || ',' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"id_curso": ' || :NEW.ID_CURSO ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_CURSO', v_operacao, :NEW.ID_USUARIO_CURSO,
            NULL, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"nota_final": ' || NVL(:OLD.NOTA_FINAL, 0) || ',' ||
            '"certificado": "' || :OLD.CERTIFICADO || '"' ||
            '}';
        v_dados_novos := '{' ||
            '"nota_final": ' || NVL(:NEW.NOTA_FINAL, 0) || ',' ||
            '"certificado": "' || :NEW.CERTIFICADO || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_CURSO', v_operacao, :NEW.ID_USUARIO_CURSO,
            v_dados_antigos, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_usuario_curso": ' || :OLD.ID_USUARIO_CURSO ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'USUARIO_CURSO', v_operacao, :OLD.ID_USUARIO_CURSO,
            v_dados_antigos, NULL, :OLD.ID_USUARIO
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_CANDIDATURA
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_CANDIDATURA
AFTER INSERT OR UPDATE OR DELETE ON CANDIDATURA
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_candidatura": ' || :NEW.ID_CANDIDATURA || ',' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"id_vaga": ' || :NEW.ID_VAGA || ',' ||
            '"status": "' || :NEW.STATUS || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CANDIDATURA', v_operacao, :NEW.ID_CANDIDATURA,
            NULL, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF UPDATING THEN
        v_operacao := 'UPDATE';
        v_dados_antigos := '{' ||
            '"status": "' || :OLD.STATUS || '",' ||
            '"score_compatibilidade": ' || NVL(:OLD.SCORE_COMPATIBILIDADE, 0) ||
            '}';
        v_dados_novos := '{' ||
            '"status": "' || :NEW.STATUS || '",' ||
            '"score_compatibilidade": ' || NVL(:NEW.SCORE_COMPATIBILIDADE, 0) ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CANDIDATURA', v_operacao, :NEW.ID_CANDIDATURA,
            v_dados_antigos, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_candidatura": ' || :OLD.ID_CANDIDATURA ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'CANDIDATURA', v_operacao, :OLD.ID_CANDIDATURA,
            v_dados_antigos, NULL, :OLD.ID_USUARIO
        );
    END IF;
END;
/

-- =====================================================
-- TRIGGER: AUDITORIA_HISTORICO_LOGIN
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_AUD_HISTORICO_LOGIN
AFTER INSERT OR UPDATE OR DELETE ON HISTORICO_LOGIN
FOR EACH ROW
DECLARE
    v_operacao VARCHAR2(10);
    v_dados_antigos CLOB;
    v_dados_novos CLOB;
BEGIN
    IF INSERTING THEN
        v_operacao := 'INSERT';
        v_dados_novos := '{' ||
            '"id_login": ' || :NEW.ID_LOGIN || ',' ||
            '"id_usuario": ' || :NEW.ID_USUARIO || ',' ||
            '"ip_address": "' || NVL(:NEW.IP_ADDRESS, '') || '"' ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'HISTORICO_LOGIN', v_operacao, :NEW.ID_LOGIN,
            NULL, v_dados_novos, :NEW.ID_USUARIO
        );
    ELSIF DELETING THEN
        v_operacao := 'DELETE';
        v_dados_antigos := '{' ||
            '"id_login": ' || :OLD.ID_LOGIN ||
            '}';
        PKG_AUDITORIA.REGISTRAR_AUDITORIA(
            'HISTORICO_LOGIN', v_operacao, :OLD.ID_LOGIN,
            v_dados_antigos, NULL, :OLD.ID_USUARIO
        );
    END IF;
END;
/

COMMIT;

