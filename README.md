# PROJETO: O FUTURO DO TRABALHO
## Banco de Dados Relacional em Oracle

### 📋 Descrição
Solução completa de banco de dados relacional em Oracle desenvolvida para o tema "O Futuro do Trabalho", contendo modelagem, implementação física, procedures, funções, triggers, empacotamento e carga de dados.

### ✅ Requisitos Atendidos

#### 1. Modelagem de Banco de Dados Relacional (10 pontos)
- ✅ Modelo na 3ª Forma Normal (3FN)
- ✅ Cardinalidades corretas
- ✅ Entidades e relacionamentos coerentes com o tema
- ✅ Script SQL de criação completo
- ✅ Primary Keys, Foreign Keys e Constraints

#### 2. Procedures e Funções (20 pontos)

##### 2.1 Procedures de Inserção
- ✅ Procedures parametrizadas para todas as tabelas
- ✅ Tratamento de erros e validações
- ✅ Mensagens adequadas
- ✅ Carga mínima de 10 registros por tabela
- ✅ Dados coerentes com o tema

##### 2.2 Função 1 – Conversão Manual para JSON (15 pontos)
- ✅ JSON construído manualmente via concatenação de strings
- ✅ **PROIBIDO usar funções nativas do Oracle** (TO_JSON, JSON_OBJECT, etc.)
- ✅ Tratamento de pelo menos 3 tipos de exceções
- ✅ Mensagens personalizadas e registro via DBMS_OUTPUT
- ✅ JSON com significado real para o tema

##### 2.3 Função 2 – Validação e Cálculos (15 pontos)
- ✅ Uso de expressões regulares (REGEXP) para validação
- ✅ Validação de e-mail corporativo
- ✅ Validação de CPF
- ✅ Validação de código de usuário
- ✅ Cálculo de compatibilidade entre usuário e vaga
- ✅ Tratamento robusto de exceções
- ✅ Alinhada ao tema

##### 2.4 Triggers de Auditoria
- ✅ Triggers para todas as tabelas
- ✅ Registro de INSERT, UPDATE e DELETE
- ✅ Gravação em tabela de auditoria
- ✅ Uso de BEFORE/AFTER conforme necessidade

##### 2.5 Procedure para Exportar Dataset em JSON
- ✅ Gera JSON completo com todos os dados relevantes
- ✅ JSON montado manualmente (sem built-ins)
- ✅ Pronto para consumo por IA, WebService ou sistema de recomendação

#### 3. Empacotamento de Código PL/SQL (10 pontos)
- ✅ Packages organizados por função lógica:
  - `PKG_USUARIO` - Procedures e funções de usuário
  - `PKG_VAGA` - Procedures de vaga
  - `PKG_COMPETENCIA` - Procedures de competência
  - `PKG_CURSO` - Procedures de curso
  - `PKG_RELATORIO` - Funções JSON e cálculos
  - `PKG_AUDITORIA` - Funções de auditoria
- ✅ CREATE OR REPLACE PACKAGE e PACKAGE BODY
- ✅ Código modularizado e reaproveitável

### 📁 Estrutura de Arquivos

```
GLOBAL_BANCO/
├── 00_MODELO_LOGICO_DER.md          # Modelo lógico e DER
├── 01_CREATE_TABLES.sql              # Criação de tabelas, PKs, FKs, constraints
├── 02_CREATE_PACKAGES.sql            # Packages com procedures e funções
├── 03_CREATE_TRIGGERS.sql            # Triggers de auditoria
├── 04_LOAD_DATA.sql                  # Carga de dados (mínimo 10 por tabela)
├── 05_EXECUTE_ALL.sql                # Script mestre de execução
├── 06_DEMONSTRACAO.sql               # Script de demonstração
└── README.md                         # Este arquivo
```

### 🚀 Como Executar

#### Opção 1: Execução Completa (Recomendado)
```sql
@05_EXECUTE_ALL.sql
```

#### Opção 2: Execução Manual (Passo a Passo)
```sql
-- 1. Criar tabelas
@01_CREATE_TABLES.sql

-- 2. Criar packages
@02_CREATE_PACKAGES.sql

-- 3. Criar triggers
@03_CREATE_TRIGGERS.sql

-- 4. Carregar dados
@04_LOAD_DATA.sql

-- 5. Executar demonstrações
@06_DEMONSTRACAO.sql
```

### 📊 Modelo de Dados

#### Entidades Principais
- **USUARIO**: Profissionais que buscam oportunidades ou requalificação
- **VAGA**: Oportunidades de trabalho disponíveis
- **COMPETENCIA**: Habilidades e competências relevantes
- **CURSO**: Cursos e treinamentos para requalificação

#### Tabelas de Relacionamento
- **USUARIO_COMPETENCIA**: Competências dos usuários
- **VAGA_COMPETENCIA**: Competências requeridas nas vagas
- **CURSO_COMPETENCIA**: Competências desenvolvidas nos cursos
- **USUARIO_CURSO**: Histórico de cursos dos usuários
- **CANDIDATURA**: Candidaturas de usuários a vagas

#### Tabelas Auxiliares
- **HISTORICO_LOGIN**: Registro de acessos
- **AUDITORIA**: Registro de todas as operações

### 🔧 Funcionalidades Principais

#### 1. Função de Conversão JSON Manual
```sql
SELECT PKG_RELATORIO.CONVERTER_USUARIO_JSON(1) FROM DUAL;
```
- Converte dados do usuário para JSON
- Construção manual (sem built-ins)
- Tratamento de exceções robusto

#### 2. Função de Cálculo de Compatibilidade
```sql
SELECT PKG_RELATORIO.CALCULAR_COMPATIBILIDADE_VAGA(2, 2) FROM DUAL;
```
- Calcula score de compatibilidade entre usuário e vaga
- Validações com REGEXP (e-mail, CPF, código)
- Retorna JSON com resultado

#### 3. Exportação de Dataset
```sql
DECLARE
    v_json CLOB;
BEGIN
    PKG_RELATORIO.EXPORTAR_DATASET_JSON(v_json);
    DBMS_OUTPUT.PUT_LINE(v_json);
END;
```

#### 4. Validações REGEXP
```sql
-- Validar e-mail
SELECT PKG_USUARIO.VALIDAR_EMAIL('usuario@dominio.com') FROM DUAL;

-- Validar CPF
SELECT PKG_USUARIO.VALIDAR_CPF('123.456.789-00') FROM DUAL;
```

### 📈 Estatísticas de Carga

- **Usuários**: 12 registros
- **Competências**: 15 registros
- **Vagas**: 12 registros
- **Cursos**: 12 registros
- **Usuário_Competência**: 20+ associações
- **Vaga_Competência**: 15+ associações
- **Candidaturas**: 12 registros
- **Usuário_Curso**: 12 registros
- **Histórico_Login**: 12 registros

### ✅ Critérios de Avaliação

- ✅ Modelagem correta e na 3FN
- ✅ Procedures parametrizadas
- ✅ Função JSON manual sem built-ins
- ✅ Função com REGEXP e exceções
- ✅ Triggers de auditoria
- ✅ Packages organizando o código
- ✅ Carga mínima com 10 registros por tabela
- ✅ Coerência total com o tema "O Futuro do Trabalho"

### 📝 Notas Importantes

1. **JSON Manual**: Todas as funções JSON são construídas manualmente via concatenação de strings, sem uso de funções nativas do Oracle.

2. **REGEXP**: A função de validação utiliza expressões regulares para validar e-mail, CPF e código de usuário.

3. **Auditoria**: Todos os INSERT, UPDATE e DELETE são registrados automaticamente via triggers.

4. **Tratamento de Exceções**: Todas as funções possuem tratamento robusto de exceções com mensagens personalizadas.

5. **Dados Realistas**: Todos os dados inseridos são coerentes com o tema "O Futuro do Trabalho", incluindo profissões, competências e vagas relacionadas a tecnologias emergentes.

### 🔍 Verificações

Para verificar se tudo foi criado corretamente:

```sql
-- Verificar tabelas
SELECT table_name FROM user_tables ORDER BY table_name;

-- Verificar packages
SELECT object_name FROM user_objects WHERE object_type = 'PACKAGE' ORDER BY object_name;

-- Verificar triggers
SELECT trigger_name FROM user_triggers ORDER BY trigger_name;

-- Verificar registros de auditoria
SELECT COUNT(*) FROM AUDITORIA;

-- Verificar dados carregados
SELECT 'USUARIO' AS tabela, COUNT(*) AS total FROM USUARIO
UNION ALL
SELECT 'VAGA', COUNT(*) FROM VAGA
UNION ALL
SELECT 'COMPETENCIA', COUNT(*) FROM COMPETENCIA
UNION ALL
SELECT 'CURSO', COUNT(*) FROM CURSO;
```

### 📧 Suporte

Para dúvidas ou problemas, verifique:
1. Logs de erro no DBMS_OUTPUT
2. Tabela de auditoria para operações realizadas
3. Scripts de demonstração para exemplos de uso

---

**Desenvolvido para atender 100% dos requisitos do projeto de Banco de Dados Relacional em Oracle.**

