# Projeto de Ingestão de Dados: Perfil do Eleitorado TSE 2024

Este repositório documenta o processo técnico de superação de limites de software para a carga e validação de grandes volumes de dados (Big Data Eleitoral).

## 🚀 Desafios e Soluções Técnicas

### 1. Superando o Timeout do MySQL (Erro 2013)
Ao tentar importar o arquivo de **1GB**, o MySQL Workbench encerrava a conexão aos 30 segundos. 
- **Ajuste:** Alteração das preferências de `DBMS connection read timeout` para **600s**.
- **Resultado:** Estabilidade total para a ingestão de quase 4 milhões de linhas.

### 2. A "Falácia" do Microsoft Excel
Durante a validação, o Excel mostrou apenas **1.048.576 linhas**, causando dúvida sobre a integridade do arquivo.
- **Fato Técnico:** O Excel possui um limite rígido de 1 milhão de linhas. O arquivo real possui **3.847.144**.
- **Validação:** Utilizamos um script Python customizado para ler o arquivo em modo binário, confirmando a contagem total em menos de 2 segundos.

### 3. Pipeline de Importação Otimizado
O comando `LOAD DATA INFILE` foi configurado para máxima performance, ignorando inconsistências de colunas vazias que travariam uma importação comum.

```sql
LOAD DATA INFILE 'perfil_eleitor_secao_2024_CE.csv'
IGNORE INTO TABLE perfil_eleitor
CHARACTER SET latin1
FIELDS TERMINATED BY ';' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

