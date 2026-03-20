# 📑 Guia Passo a Passo: Engenharia de Ingestão de Dados (SQL)

Para processar um arquivo de **1GB** com quase **4 milhões de registros**, não utilizamos importadores comuns. Utilizamos o motor de alta performance do MySQL via comandos de script. Abaixo, a explicação de cada etapa:

---

### 1. Preparação e Performance (Tuning)
Antes da carga, configuramos o ambiente para ignorar travas que deixariam o processo lento:

*   **`SET sql_mode = '';`**: Desativa o "modo rigoroso". Isso permite que, se uma linha do CSV estiver levemente fora do padrão (coluna sobrando ou faltando), o MySQL preencha com vazio e continue, em vez de cancelar a operação.
*   **`SET autocommit = 0;`**: Impede que o MySQL salve o arquivo linha por linha no disco. Ele guarda tudo na memória RAM e só grava no final, aumentando a velocidade em até 10x.

---

### 2. O Comando Principal: `LOAD DATA INFILE`
Este é o comando de "Bulk Insert" (Inserção em Massa). Ele lê o arquivo diretamente do sistema de arquivos do Windows para as tabelas.

*   **`CHARACTER SET latin1`**: Define a codificação para o padrão da Europa Ocidental/Brasil. Essencial para que nomes como "Fortaleza" e "Eleição" não fiquem com caracteres corrompidos (ex: `Fortalez`).
*   **`FIELDS TERMINATED BY ';'`**: Informa que o caractere que separa uma coluna da outra no arquivo do TSE é o ponto e vírgula.
*   **`ENCLOSED BY '"'`**: Indica que campos de texto estão protegidos por aspas (ex: `"CE"`). O MySQL remove as aspas e importa apenas o conteúdo.
*   **`LINES TERMINATED BY '\n'`**: Define o fim de cada registro. Usar `\n` ou `\r\n` garante que o MySQL saiba exatamente onde termina um eleitor e começa o próximo.

---

### 3. Tratamento de Cabeçalho e Lixo Eletrônico
*   **`IGNORE 1 ROWS`**: O arquivo CSV original traz os nomes das colunas na primeira linha (`DT_GERACAO`, `ANO_ELEICAO`). Este comando pula essa linha para que ela não seja inserida como se fosse um "eleitor fake" no banco.
*   **`TRUNCATE TABLE`**: Limpa a tabela antes de começar, garantindo que não existam dados duplicados de tentativas anteriores.

---

### 4. Finalização e Persistência
*   **`COMMIT;`**: Após ler os 3.8 milhões de linhas, este comando "carimba" os dados no banco de forma permanente. Sem ele, se a conexão caísse, os dados seriam perdidos.
*   **`SELECT COUNT(*)`**: A prova real. Se o total bater com o contador do Python (menos o cabeçalho), a integridade dos dados está confirmada.

---

## 💡 Por que fizemos assim?
> "Enquanto o Excel trava com 1 milhão de linhas e o Import Wizard do Workbench levaria horas, o script SQL processa o arquivo de 1GB em menos de um minuto, tratando erros de layout automaticamente e garantindo que nenhum dado do eleitorado cearense fosse descartado."
