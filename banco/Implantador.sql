-- 1. Limpa tudo
SET sql_mode = ''; 
TRUNCATE TABLE perfil_eleitor;

-- 2. Carga Flexível
-- Removi a lista manual de colunas para ele tentar encaixar direto na estrutura da tabela
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/perfil_eleitor_secao_2024_CE.csv'
INTO TABLE perfil_eleitor
CHARACTER SET latin1
FIELDS TERMINATED BY ';' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n' -- Testaremos apenas \n, caso o \r esteja sobrando
IGNORE 1 ROWS;

-- 3. Se o erro 1261 persistir, vamos forçar a entrada ignorando os avisos:
-- Rode o comando abaixo se o de cima falhar:
-- LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/perfil_eleitor_secao_2024_CE.csv' INTO TABLE perfil_eleitor CHARACTER SET latin1 FIELDS TERMINATED BY ';' ENCLOSED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

COMMIT;

SELECT COUNT(*) FROM perfil_eleitor;

SELECT * FROM perfil_eleitor LIMIT 10;