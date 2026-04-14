#!/usr/bin/env python3
import re
import random
import string
import sys

def gerar_nome_aleatorio(tamanho=8):
    """Gera um nome aleatório de arquivo."""
    letras = string.ascii_lowercase
    return ''.join(random.choice(letras) for _ in range(tamanho))

def dividir_latex(arquivo_entrada):
    """Lê um documento LaTeX e divide em seções e subseções."""
    
    with open(arquivo_entrada, 'r', encoding='utf-8') as f:
        conteudo = f.read()
    
    # Padrões para encontrar seções e subseções
    padrao_secao = r'\\section\{([^}]+)\}'
    padrao_subsecao = r'\\subsection\{([^}]+)\}'
    
    secoes = []
    subsecoes = []
    
    # Encontrar todas as seções
    for match in re.finditer(padrao_secao, conteudo):
        titulo = match.group(1)
        posicao = match.start()
        secoes.append({'titulo': titulo, 'posicao': posicao, 'tipo': 'section'})
    
    # Encontrar todas as subseções
    for match in re.finditer(padrao_subsecao, conteudo):
        titulo = match.group(1)
        posicao = match.start()
        subsecoes.append({'titulo': titulo, 'posicao': posicao, 'tipo': 'subsection'})
    
    return secoes, subsecoes

def main():
    if len(sys.argv) < 2:
        print("Uso: python dividir_latex.py <arquivo.tex>")
        sys.exit(1)
    
    arquivo_entrada = sys.argv[1]
    
    try:
        secoes, subsecoes = dividir_latex(arquivo_entrada)
    except FileNotFoundError:
        print(f"Erro: Arquivo '{arquivo_entrada}' não encontrado.")
        sys.exit(1)
    
    # Gerar nome aleatório para o arquivo de saída
    nome_aleatorio = gerar_nome_aleatorio()
    arquivo_saida = f"/workspace/{nome_aleatorio}_secoes.txt"
    
    # Escrever resultados no arquivo
    with open(arquivo_saida, 'w', encoding='utf-8') as f:
        f.write("=" * 60 + "\n")
        f.write("DIVISÃO DO DOCUMENTO LaTeX EM SEÇÕES E SUBSEÇÕES\n")
        f.write("=" * 60 + "\n\n")
        
        f.write(f"Arquivo original: {arquivo_entrada}\n")
        f.write(f"Arquivo de saída: {arquivo_saida}\n\n")
        
        f.write("-" * 60 + "\n")
        f.write("SEÇÕES ENCONTRADAS:\n")
        f.write("-" * 60 + "\n")
        
        for i, secao in enumerate(secoes, 1):
            f.write(f"{i}. {secao['titulo']}\n")
        
        f.write(f"\nTotal de seções: {len(secoes)}\n\n")
        
        f.write("-" * 60 + "\n")
        f.write("SUBSEÇÕES ENCONTRADAS:\n")
        f.write("-" * 60 + "\n")
        
        for i, subsecao in enumerate(subsecoes, 1):
            f.write(f"{i}. {subsecao['titulo']}\n")
        
        f.write(f"\nTotal de subseções: {len(subsecoes)}\n\n")
        
        f.write("=" * 60 + "\n")
        f.write("ESTRUTURA COMPLETA:\n")
        f.write("=" * 60 + "\n\n")
        
        # Combinar e ordenar por posição
        todos = secoes + subsecoes
        todos.sort(key=lambda x: x['posicao'])
        
        for item in todos:
            indentacao = "  " if item['tipo'] == 'subsection' else ""
            prefixo = "  └── " if item['tipo'] == 'subsection' else "► "
            f.write(f"{indentacao}{prefixo}{item['titulo']}\n")
    
    print(f"Documento dividido com sucesso!")
    print(f"Arquivo salvo como: {arquivo_saida}")
    print(f"\nResumo:")
    print(f"  - {len(secoes)} seções encontradas")
    print(f"  - {len(subsecoes)} subseções encontradas")

if __name__ == "__main__":
    main()
