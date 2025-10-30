# Armazenar Dados em Array e Salvar em Arquivo com Nome Aleatório

Este projeto contém um código em VBA (Visual Basic for Applications) que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Gerar um nome de arquivo aleatório
3. Salvar os dados em um novo arquivo Excel

## Como usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor do VBA
2. Insira um novo módulo (`Inserir > Módulo`)
3. Cole o código da função `ArmazenarDadosEmArrayESalvar()` no módulo
4. Execute a macro

A macro irá:
- Ler todos os dados da planilha ativa
- Armazenar esses dados em um array bidimensional
- Criar um novo arquivo Excel com os dados
- Salvar o arquivo com um nome aleatório no formato: `Dados_[número_aleatório]_[data_hora].xlsx`

## Detalhes técnicos

- O array é dimensionado dinamicamente com base na quantidade de dados na planilha
- O nome do arquivo inclui um número aleatório e a data/hora atual para garantir unicidade
- A macro exibe uma mensagem de confirmação quando o processo é concluído com sucesso