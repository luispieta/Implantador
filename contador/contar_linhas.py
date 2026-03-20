import os
import time

# Nome sugerido para este arquivo: contar_linhas.py

def contar_linhas_fast(caminho_arquivo):
    if not os.path.exists(caminho_arquivo):
        print(f"Erro: O arquivo não foi encontrado em: {caminho_arquivo}")
        return

    print(f"Analisando arquivo: {os.path.basename(caminho_arquivo)}")
    inicio = time.time()
    
    count = 0
    # Abrindo em modo binário para máxima velocidade em arquivos grandes
    with open(caminho_arquivo, 'rb') as f:
        for line in f:
            count += 1
    
    fim = time.time()
    tempo_total = fim - inicio
    
    print("-" * 30)
    print(f"Total de linhas: {count:,}".replace(',', '.'))
    print(f"Tempo de execução: {tempo_total:.2f} segundos")
    print("-" * 30)

if __name__ == "__main__":
    # Caminho exato onde você colocou o CSV para o MySQL ler
    arquivo_tse = r'C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\perfil_eleitor_secao_2024_CE.csv'
    
    contar_linhas_fast(arquivo_tse)