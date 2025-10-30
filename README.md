# Armazenar Dados em Array VBA e Salvar em Arquivo

Este projeto contém um código VBA que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos

- `ArmazenarDadosArray.bas`: Contém o código VBA com duas sub-rotinas principais:
  - `ExemploPreencherDados()`: Preenche a planilha com dados de exemplo para testar o código
  - `ArmazenarDadosEmArrayESalvar()`: Lê os dados da planilha, armazena em um array e salva em um arquivo com nome aleatório

## Como usar

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. Vá para `Inserir > Módulo`
3. Copie e cole o conteúdo do arquivo `ArmazenarDadosArray.bas`
4. Execute a sub-rotina `ExemploPreencherDados()` para criar dados de exemplo
5. Execute a sub-rotina `ArmazenarDadosEmArrayESalvar()` para armazenar os dados em um array e salvá-los em um arquivo

## Funcionalidades

- Leitura automática de todas as linhas e colunas com dados
- Armazenamento dos dados em um array bidimensional
- Geração de nome aleatório para o arquivo de saída (com data/hora e número aleatório)
- Exportação dos dados para um arquivo de texto (.txt) separado por tabulações

O nome do arquivo de saída terá o formato: `Dados_YYYYMMDD_hhmmss_numeroAleatorio.txt`