-- =====================================================
-- SCRIPT DE CARGA DE DADOS
-- TEMA: O FUTURO DO TRABALHO
-- Mínimo 10 registros por tabela usando procedures
-- =====================================================

SET SERVEROUTPUT ON;

-- Variáveis para armazenar IDs gerados
DECLARE
    -- IDs de Usuários
    v_id_u1 NUMBER; v_id_u2 NUMBER; v_id_u3 NUMBER; v_id_u4 NUMBER; v_id_u5 NUMBER;
    v_id_u6 NUMBER; v_id_u7 NUMBER; v_id_u8 NUMBER; v_id_u9 NUMBER; v_id_u10 NUMBER;
    v_id_u11 NUMBER; v_id_u12 NUMBER;
    
    -- IDs de Competências
    v_id_c1 NUMBER; v_id_c2 NUMBER; v_id_c3 NUMBER; v_id_c4 NUMBER; v_id_c5 NUMBER;
    v_id_c6 NUMBER; v_id_c7 NUMBER; v_id_c8 NUMBER; v_id_c9 NUMBER; v_id_c10 NUMBER;
    v_id_c11 NUMBER; v_id_c12 NUMBER; v_id_c13 NUMBER; v_id_c14 NUMBER; v_id_c15 NUMBER;
    
    -- IDs de Vagas
    v_id_v1 NUMBER; v_id_v2 NUMBER; v_id_v3 NUMBER; v_id_v4 NUMBER; v_id_v5 NUMBER;
    v_id_v6 NUMBER; v_id_v7 NUMBER; v_id_v8 NUMBER; v_id_v9 NUMBER; v_id_v10 NUMBER;
    v_id_v11 NUMBER; v_id_v12 NUMBER;
    
    -- IDs de Cursos
    v_id_cur1 NUMBER; v_id_cur2 NUMBER; v_id_cur3 NUMBER; v_id_cur4 NUMBER; v_id_cur5 NUMBER;
    v_id_cur6 NUMBER; v_id_cur7 NUMBER; v_id_cur8 NUMBER; v_id_cur9 NUMBER; v_id_cur10 NUMBER;
    v_id_cur11 NUMBER; v_id_cur12 NUMBER;
    
    -- IDs auxiliares
    v_id_aux NUMBER;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('INICIANDO CARGA DE DADOS');
    DBMS_OUTPUT.PUT_LINE('========================================');
    
    -- =====================================================
    -- INSERIR COMPETÊNCIAS (15 registros)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Inserindo Competências...');
    
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Machine Learning', 'TECNICA', 'Aprendizado de máquina e algoritmos de IA', 'AVANCADO', v_id_c1);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Python', 'TECNICA', 'Linguagem de programação para ciência de dados', 'INTERMEDIARIO', v_id_c2);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('SQL', 'TECNICA', 'Linguagem para manipulação de bancos de dados', 'INTERMEDIARIO', v_id_c3);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Cloud Computing', 'TECNICA', 'Computação em nuvem (AWS, Azure, GCP)', 'AVANCADO', v_id_c4);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Data Science', 'TECNICA', 'Análise e interpretação de dados complexos', 'AVANCADO', v_id_c5);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Inteligência Artificial', 'EMERGENTE', 'Desenvolvimento de sistemas inteligentes', 'AVANCADO', v_id_c6);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Blockchain', 'EMERGENTE', 'Tecnologia de cadeia de blocos', 'AVANCADO', v_id_c7);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Automação de Processos', 'TECNICA', 'RPA e automação de tarefas repetitivas', 'INTERMEDIARIO', v_id_c8);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Pensamento Crítico', 'SOFT_SKILL', 'Capacidade de análise e avaliação', 'BASICO', v_id_c9);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Adaptabilidade', 'SOFT_SKILL', 'Capacidade de se adaptar a mudanças', 'BASICO', v_id_c10);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Comunicação', 'SOFT_SKILL', 'Habilidade de comunicação eficaz', 'BASICO', v_id_c11);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Trabalho em Equipe', 'SOFT_SKILL', 'Colaboração e trabalho colaborativo', 'BASICO', v_id_c12);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('DevOps', 'TECNICA', 'Integração entre desenvolvimento e operações', 'INTERMEDIARIO', v_id_c13);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Cibersegurança', 'TECNICA', 'Proteção de sistemas e dados', 'AVANCADO', v_id_c14);
    PKG_COMPETENCIA.INSERIR_COMPETENCIA('Metaverso e Realidade Virtual', 'EMERGENTE', 'Tecnologias imersivas e ambientes virtuais', 'AVANCADO', v_id_c15);
    
    -- =====================================================
    -- INSERIR USUÁRIOS (12 registros)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Inserindo Usuários...');
    
    PKG_USUARIO.INSERIR_USUARIO('João Silva', 'joao.silva@email.com', '123.456.789-00', TO_DATE('1990-05-15', 'YYYY-MM-DD'), 
        'Desenvolvedor Backend', 'São Paulo', 'SP', 'ATIVO', v_id_u1);
    PKG_USUARIO.INSERIR_USUARIO('Maria Santos', 'maria.santos@tech.com', '234.567.890-11', TO_DATE('1988-03-20', 'YYYY-MM-DD'), 
        'Analista de Dados', 'Rio de Janeiro', 'RJ', 'ATIVO', v_id_u2);
    PKG_USUARIO.INSERIR_USUARIO('Pedro Oliveira', 'pedro.oliveira@email.com', '345.678.901-22', TO_DATE('1992-07-10', 'YYYY-MM-DD'), 
        'Desenvolvedor Full Stack', 'Belo Horizonte', 'MG', 'ATIVO', v_id_u3);
    PKG_USUARIO.INSERIR_USUARIO('Ana Costa', 'ana.costa@empresa.com', '456.789.012-33', TO_DATE('1995-11-25', 'YYYY-MM-DD'), 
        'Cientista de Dados', 'Porto Alegre', 'RS', 'ATIVO', v_id_u4);
    PKG_USUARIO.INSERIR_USUARIO('Carlos Ferreira', 'carlos.ferreira@email.com', '567.890.123-44', TO_DATE('1987-02-14', 'YYYY-MM-DD'), 
        'Arquiteto de Cloud', 'Brasília', 'DF', 'ATIVO', v_id_u5);
    PKG_USUARIO.INSERIR_USUARIO('Juliana Alves', 'juliana.alves@tech.com', '678.901.234-55', TO_DATE('1993-09-08', 'YYYY-MM-DD'), 
        'Especialista em IA', 'Curitiba', 'PR', 'ATIVO', v_id_u6);
    PKG_USUARIO.INSERIR_USUARIO('Roberto Lima', 'roberto.lima@email.com', '789.012.345-66', TO_DATE('1991-12-30', 'YYYY-MM-DD'), 
        'Desenvolvedor Python', 'Recife', 'PE', 'ATIVO', v_id_u7);
    PKG_USUARIO.INSERIR_USUARIO('Fernanda Rocha', 'fernanda.rocha@empresa.com', '890.123.456-77', TO_DATE('1989-06-18', 'YYYY-MM-DD'), 
        'Analista de Segurança', 'Salvador', 'BA', 'ATIVO', v_id_u8);
    PKG_USUARIO.INSERIR_USUARIO('Lucas Martins', 'lucas.martins@email.com', '901.234.567-88', TO_DATE('1994-04-05', 'YYYY-MM-DD'), 
        'DevOps Engineer', 'Fortaleza', 'CE', 'ATIVO', v_id_u9);
    PKG_USUARIO.INSERIR_USUARIO('Patricia Souza', 'patricia.souza@tech.com', '012.345.678-99', TO_DATE('1996-08-22', 'YYYY-MM-DD'), 
        'Product Manager', 'Manaus', 'AM', 'ATIVO', v_id_u10);
    PKG_USUARIO.INSERIR_USUARIO('Rafael Barbosa', 'rafael.barbosa@email.com', '111.222.333-44', TO_DATE('1990-01-12', 'YYYY-MM-DD'), 
        'Desenvolvedor Java', 'Campinas', 'SP', 'ATIVO', v_id_u11);
    PKG_USUARIO.INSERIR_USUARIO('Camila Ribeiro', 'camila.ribeiro@empresa.com', '222.333.444-55', TO_DATE('1992-10-28', 'YYYY-MM-DD'), 
        'UX/UI Designer', 'Florianópolis', 'SC', 'ATIVO', v_id_u12);
    
    -- =====================================================
    -- INSERIR COMPETÊNCIAS DOS USUÁRIOS (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Associando Competências aos Usuários...');
    
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u1, v_id_c2, 8, v_id_aux); -- João - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u1, v_id_c3, 9, v_id_aux); -- João - SQL
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u2, v_id_c2, 7, v_id_aux); -- Maria - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u2, v_id_c5, 8, v_id_aux); -- Maria - Data Science
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u2, v_id_c3, 9, v_id_aux); -- Maria - SQL
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u3, v_id_c2, 9, v_id_aux); -- Pedro - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u3, v_id_c13, 7, v_id_aux); -- Pedro - DevOps
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u4, v_id_c1, 9, v_id_aux); -- Ana - Machine Learning
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u4, v_id_c2, 10, v_id_aux); -- Ana - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u4, v_id_c5, 9, v_id_aux); -- Ana - Data Science
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u5, v_id_c4, 10, v_id_aux); -- Carlos - Cloud Computing
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u6, v_id_c6, 9, v_id_aux); -- Juliana - IA
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u6, v_id_c1, 10, v_id_aux); -- Juliana - Machine Learning
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u7, v_id_c2, 8, v_id_aux); -- Roberto - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u8, v_id_c14, 9, v_id_aux); -- Fernanda - Cibersegurança
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u9, v_id_c13, 9, v_id_aux); -- Lucas - DevOps
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u9, v_id_c4, 8, v_id_aux); -- Lucas - Cloud
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u10, v_id_c9, 10, v_id_aux); -- Patricia - Pensamento Crítico
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u10, v_id_c11, 9, v_id_aux); -- Patricia - Comunicação
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u11, v_id_c2, 7, v_id_aux); -- Rafael - Python
    PKG_USUARIO.INSERIR_USUARIO_COMPETENCIA(v_id_u12, v_id_c11, 10, v_id_aux); -- Camila - Comunicação
    
    -- =====================================================
    -- INSERIR CURSOS (12 registros)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Inserindo Cursos...');
    
    PKG_CURSO.INSERIR_CURSO('Data Science Bootcamp', 'Curso intensivo de ciência de dados com Python e Machine Learning', 
        'Tech Academy', 200, 'ONLINE', 2500.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), v_id_cur1);
    PKG_CURSO.INSERIR_CURSO('Machine Learning Avançado', 'Aprofundamento em algoritmos de ML e Deep Learning', 
        'AI Institute', 120, 'HIBRIDO', 3500.00, TO_DATE('2024-04-15', 'YYYY-MM-DD'), TO_DATE('2024-08-15', 'YYYY-MM-DD'), v_id_cur2);
    PKG_CURSO.INSERIR_CURSO('Cloud Computing com AWS', 'Certificação em serviços AWS e arquitetura em nuvem', 
        'Cloud School', 80, 'ONLINE', 1800.00, TO_DATE('2024-02-01', 'YYYY-MM-DD'), TO_DATE('2024-05-01', 'YYYY-MM-DD'), v_id_cur3);
    PKG_CURSO.INSERIR_CURSO('Python para Análise de Dados', 'Curso prático de Python focado em análise de dados', 
        'Data Academy', 60, 'ONLINE', 1200.00, TO_DATE('2024-01-10', 'YYYY-MM-DD'), TO_DATE('2024-03-10', 'YYYY-MM-DD'), v_id_cur4);
    PKG_CURSO.INSERIR_CURSO('Inteligência Artificial Aplicada', 'Aplicações práticas de IA em negócios', 
        'Future Tech', 100, 'HIBRIDO', 2800.00, TO_DATE('2024-05-01', 'YYYY-MM-DD'), TO_DATE('2024-08-01', 'YYYY-MM-DD'), v_id_cur5);
    PKG_CURSO.INSERIR_CURSO('DevOps e CI/CD', 'Integração contínua e entrega contínua com ferramentas modernas', 
        'DevOps Pro', 90, 'ONLINE', 2200.00, TO_DATE('2024-03-15', 'YYYY-MM-DD'), TO_DATE('2024-06-15', 'YYYY-MM-DD'), v_id_cur6);
    PKG_CURSO.INSERIR_CURSO('Cibersegurança Essencial', 'Fundamentos de segurança da informação e proteção de dados', 
        'Security Academy', 70, 'PRESENCIAL', 1900.00, TO_DATE('2024-04-01', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), v_id_cur7);
    PKG_CURSO.INSERIR_CURSO('Blockchain e Criptomoedas', 'Tecnologia blockchain e desenvolvimento de aplicações descentralizadas', 
        'Blockchain Institute', 110, 'ONLINE', 3000.00, TO_DATE('2024-06-01', 'YYYY-MM-DD'), TO_DATE('2024-09-30', 'YYYY-MM-DD'), v_id_cur8);
    PKG_CURSO.INSERIR_CURSO('Automação com RPA', 'Robotic Process Automation para automação de processos', 
        'Automation School', 50, 'ONLINE', 1500.00, TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-04-15', 'YYYY-MM-DD'), v_id_cur9);
    PKG_CURSO.INSERIR_CURSO('Soft Skills para o Futuro', 'Desenvolvimento de habilidades interpessoais essenciais', 
        'People Academy', 40, 'ONLINE', 800.00, TO_DATE('2024-01-20', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'), v_id_cur10);
    PKG_CURSO.INSERIR_CURSO('Metaverso e Realidade Virtual', 'Desenvolvimento de experiências imersivas', 
        'VR Tech', 85, 'HIBRIDO', 2400.00, TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-10-01', 'YYYY-MM-DD'), v_id_cur11);
    PKG_CURSO.INSERIR_CURSO('SQL Avançado e Big Data', 'Consultas complexas e análise de grandes volumes de dados', 
        'Data Pro', 75, 'ONLINE', 1600.00, TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2024-05-30', 'YYYY-MM-DD'), v_id_cur12);
    
    -- =====================================================
    -- ASSOCIAR COMPETÊNCIAS AOS CURSOS (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Associando Competências aos Cursos...');
    
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur1, v_id_c5, v_id_aux); -- Data Science Bootcamp - Data Science
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur1, v_id_c2, v_id_aux); -- Data Science Bootcamp - Python
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur2, v_id_c1, v_id_aux); -- ML Avançado - Machine Learning
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur2, v_id_c6, v_id_aux); -- ML Avançado - IA
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur3, v_id_c4, v_id_aux); -- Cloud AWS - Cloud Computing
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur4, v_id_c2, v_id_aux); -- Python - Python
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur4, v_id_c3, v_id_aux); -- Python - SQL
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur5, v_id_c6, v_id_aux); -- IA Aplicada - IA
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur6, v_id_c13, v_id_aux); -- DevOps - DevOps
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur7, v_id_c14, v_id_aux); -- Cibersegurança - Cibersegurança
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur8, v_id_c7, v_id_aux); -- Blockchain - Blockchain
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur9, v_id_c8, v_id_aux); -- RPA - Automação
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur10, v_id_c9, v_id_aux); -- Soft Skills - Pensamento Crítico
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur10, v_id_c11, v_id_aux); -- Soft Skills - Comunicação
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur11, v_id_c15, v_id_aux); -- VR - Metaverso
    PKG_CURSO.INSERIR_CURSO_COMPETENCIA(v_id_cur12, v_id_c3, v_id_aux); -- SQL Avançado - SQL
    
    -- =====================================================
    -- INSERIR VAGAS (12 registros)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Inserindo Vagas...');
    
    PKG_VAGA.INSERIR_VAGA('Desenvolvedor Python Sênior', 'Vaga para desenvolvedor Python com experiência em IA e Machine Learning', 
        'Tech Solutions', 8000.00, 12000.00, 'REMOTO', v_id_u1, v_id_v1);
    PKG_VAGA.INSERIR_VAGA('Cientista de Dados', 'Oportunidade para cientista de dados com conhecimento em Python, SQL e ML', 
        'Data Corp', 9000.00, 14000.00, 'HIBRIDO', v_id_u2, v_id_v2);
    PKG_VAGA.INSERIR_VAGA('Arquiteto de Cloud AWS', 'Arquiteto especializado em soluções AWS e arquitetura em nuvem', 
        'Cloud Systems', 12000.00, 18000.00, 'REMOTO', v_id_u5, v_id_v3);
    PKG_VAGA.INSERIR_VAGA('Especialista em Inteligência Artificial', 'Especialista em IA para desenvolvimento de soluções inovadoras', 
        'AI Innovations', 10000.00, 15000.00, 'HIBRIDO', v_id_u6, v_id_v4);
    PKG_VAGA.INSERIR_VAGA('DevOps Engineer', 'Engenheiro DevOps com experiência em CI/CD e automação', 
        'DevOps Solutions', 8500.00, 13000.00, 'REMOTO', v_id_u9, v_id_v5);
    PKG_VAGA.INSERIR_VAGA('Analista de Segurança Cibernética', 'Analista especializado em segurança da informação', 
        'Security Tech', 7000.00, 11000.00, 'PRESENCIAL', v_id_u8, v_id_v6);
    PKG_VAGA.INSERIR_VAGA('Desenvolvedor Full Stack', 'Desenvolvedor full stack com Python e tecnologias modernas', 
        'Web Solutions', 6000.00, 10000.00, 'REMOTO', v_id_u3, v_id_v7);
    PKG_VAGA.INSERIR_VAGA('Product Manager Tech', 'Product Manager com foco em produtos tecnológicos e inovação', 
        'Innovation Labs', 9500.00, 14000.00, 'HIBRIDO', v_id_u10, v_id_v8);
    PKG_VAGA.INSERIR_VAGA('Especialista em Blockchain', 'Desenvolvedor especializado em blockchain e criptomoedas', 
        'Blockchain Ventures', 11000.00, 16000.00, 'REMOTO', v_id_u1, v_id_v9);
    PKG_VAGA.INSERIR_VAGA('Analista de Dados Sênior', 'Analista sênior com experiência em SQL e análise de dados', 
        'Analytics Pro', 7500.00, 11500.00, 'HIBRIDO', v_id_u2, v_id_v10);
    PKG_VAGA.INSERIR_VAGA('Desenvolvedor de Automação RPA', 'Desenvolvedor para automação de processos com RPA', 
        'Automation Corp', 6500.00, 9500.00, 'REMOTO', v_id_u1, v_id_v11);
    PKG_VAGA.INSERIR_VAGA('UX/UI Designer', 'Designer de experiência do usuário para produtos digitais', 
        'Design Studio', 5500.00, 9000.00, 'HIBRIDO', v_id_u12, v_id_v12);
    
    -- =====================================================
    -- ASSOCIAR COMPETÊNCIAS ÀS VAGAS (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Associando Competências às Vagas...');
    
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v1, v_id_c2, 'S', 10, v_id_aux); -- Dev Python - Python (obrigatória)
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v1, v_id_c1, 'N', 8, v_id_aux); -- Dev Python - ML (desejável)
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v2, v_id_c5, 'S', 10, v_id_aux); -- Cientista Dados - Data Science
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v2, v_id_c2, 'S', 9, v_id_aux); -- Cientista Dados - Python
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v2, v_id_c3, 'S', 8, v_id_aux); -- Cientista Dados - SQL
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v3, v_id_c4, 'S', 10, v_id_aux); -- Arquiteto Cloud - Cloud
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v4, v_id_c6, 'S', 10, v_id_aux); -- Especialista IA - IA
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v4, v_id_c1, 'S', 9, v_id_aux); -- Especialista IA - ML
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v5, v_id_c13, 'S', 10, v_id_aux); -- DevOps - DevOps
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v6, v_id_c14, 'S', 10, v_id_aux); -- Segurança - Cibersegurança
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v7, v_id_c2, 'S', 8, v_id_aux); -- Full Stack - Python
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v8, v_id_c9, 'S', 9, v_id_aux); -- Product Manager - Pensamento Crítico
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v8, v_id_c11, 'S', 8, v_id_aux); -- Product Manager - Comunicação
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v9, v_id_c7, 'S', 10, v_id_aux); -- Blockchain - Blockchain
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v10, v_id_c3, 'S', 9, v_id_aux); -- Analista Dados - SQL
    PKG_VAGA.INSERIR_VAGA_COMPETENCIA(v_id_v11, v_id_c8, 'S', 9, v_id_aux); -- RPA - Automação
    
    -- =====================================================
    -- INSERIR CANDIDATURAS (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Registrando Candidaturas...');
    
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u1, v_id_v1, v_id_aux); -- João para Dev Python
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u2, v_id_v2, v_id_aux); -- Maria para Cientista Dados
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u3, v_id_v7, v_id_aux); -- Pedro para Full Stack
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u4, v_id_v2, v_id_aux); -- Ana para Cientista Dados
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u4, v_id_v4, v_id_aux); -- Ana para Especialista IA
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u5, v_id_v3, v_id_aux); -- Carlos para Arquiteto Cloud
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u6, v_id_v4, v_id_aux); -- Juliana para Especialista IA
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u8, v_id_v6, v_id_aux); -- Fernanda para Segurança
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u9, v_id_v5, v_id_aux); -- Lucas para DevOps
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u10, v_id_v8, v_id_aux); -- Patricia para Product Manager
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u2, v_id_v10, v_id_aux); -- Maria para Analista Dados
    PKG_VAGA.INSERIR_CANDIDATURA(v_id_u7, v_id_v1, v_id_aux); -- Roberto para Dev Python
    
    -- =====================================================
    -- INSERIR USUÁRIOS EM CURSOS (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Inscrevendo Usuários em Cursos...');
    
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u2, v_id_cur1, TO_DATE('2024-01-10', 'YYYY-MM-DD'), TO_DATE('2024-03-10', 'YYYY-MM-DD'), 95.5, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u4, v_id_cur2, TO_DATE('2024-02-01', 'YYYY-MM-DD'), NULL, NULL, 'N', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u5, v_id_cur3, TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2024-04-15', 'YYYY-MM-DD'), 88.0, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u1, v_id_cur4, TO_DATE('2024-01-05', 'YYYY-MM-DD'), TO_DATE('2024-03-05', 'YYYY-MM-DD'), 92.0, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u6, v_id_cur5, TO_DATE('2024-03-01', 'YYYY-MM-DD'), NULL, NULL, 'N', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u9, v_id_cur6, TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-05-15', 'YYYY-MM-DD'), 90.5, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u8, v_id_cur7, TO_DATE('2024-03-01', 'YYYY-MM-DD'), NULL, NULL, 'N', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u3, v_id_cur4, TO_DATE('2024-01-10', 'YYYY-MM-DD'), TO_DATE('2024-03-10', 'YYYY-MM-DD'), 87.5, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u10, v_id_cur10, TO_DATE('2024-01-20', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'), 96.0, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u7, v_id_cur4, TO_DATE('2024-02-01', 'YYYY-MM-DD'), NULL, NULL, 'N', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u2, v_id_cur12, TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-05-15', 'YYYY-MM-DD'), 91.0, 'S', v_id_aux);
    PKG_CURSO.INSERIR_USUARIO_CURSO(v_id_u1, v_id_cur2, TO_DATE('2024-04-15', 'YYYY-MM-DD'), NULL, NULL, 'N', v_id_aux);
    
    -- =====================================================
    -- INSERIR HISTÓRICO DE LOGIN (mínimo 10)
    -- =====================================================
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Registrando Histórico de Login...');
    
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u1, '192.168.1.100', 'Desktop Windows', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u2, '192.168.1.101', 'Laptop MacOS', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u3, '192.168.1.102', 'Mobile Android', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u4, '192.168.1.103', 'Desktop Linux', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u5, '192.168.1.104', 'Laptop Windows', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u6, '192.168.1.105', 'Tablet iPad', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u7, '192.168.1.106', 'Desktop Windows', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u8, '192.168.1.107', 'Laptop MacOS', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u9, '192.168.1.108', 'Mobile iOS', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u10, '192.168.1.109', 'Desktop Windows', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u11, '192.168.1.110', 'Laptop Linux', v_id_aux);
    PKG_USUARIO.INSERIR_HISTORICO_LOGIN(v_id_u12, '192.168.1.111', 'Mobile Android', v_id_aux);
    
    DBMS_OUTPUT.PUT_LINE(CHR(10) || '========================================');
    DBMS_OUTPUT.PUT_LINE('CARGA DE DADOS CONCLUÍDA COM SUCESSO!');
    DBMS_OUTPUT.PUT_LINE('========================================');
    
    COMMIT;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERRO na carga de dados: ' || SQLERRM);
        ROLLBACK;
        RAISE;
END;
/

-- Atualizar scores de compatibilidade nas candidaturas
BEGIN
    FOR cand IN (SELECT ID_CANDIDATURA, ID_USUARIO, ID_VAGA FROM CANDIDATURA) LOOP
        DECLARE
            v_json CLOB;
            v_score NUMBER;
        BEGIN
            v_json := PKG_RELATORIO.CALCULAR_COMPATIBILIDADE_VAGA(cand.ID_USUARIO, cand.ID_VAGA);
            -- Extrair score do JSON (simplificado)
            SELECT TO_NUMBER(REGEXP_SUBSTR(v_json, '"score_compatibilidade":\s*([0-9.]+)', 1, 1, NULL, 1))
            INTO v_score
            FROM DUAL;
            
            UPDATE CANDIDATURA
            SET SCORE_COMPATIBILIDADE = v_score
            WHERE ID_CANDIDATURA = cand.ID_CANDIDATURA;
        EXCEPTION
            WHEN OTHERS THEN NULL;
        END;
    END LOOP;
    COMMIT;
END;
/

COMMIT;

