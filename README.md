# Serviço Thrift Exemplo

Este projeto contém um serviço Thrift com métodos de RPC implementados como exemplo.

## Arquivos

- `exemplo_servico.thrift`: Arquivo de definição do serviço Thrift
- `exemplo_servico_thrift.py`: Implementação de servidor e cliente Thrift
- `gen-py/`: Diretório com código gerado pelo compilador Thrift

## Serviço Definido

O serviço `ServicoExemplo` contém os seguintes métodos:

- `Usuario obterUsuario(1: i32 id_usuario)` - Obtém um usuário pelo ID
- `MensagemResposta criarUsuario(1: Usuario usuario)` - Cria um novo usuário
- `MensagemResposta atualizarUsuario(1: Usuario usuario)` - Atualiza um usuário existente
- `MensagemResposta deletarUsuario(1: i32 id_usuario)` - Deleta um usuário
- `string saudacao(1: string nome)` - Retorna uma saudação
- `list<string> obterListaExemplo()` - Retorna uma lista de strings de exemplo

## Estrutura de Dados

- `Usuario`: Representa um usuário com ID, nome e email
- `MensagemResposta`: Representa uma resposta com status de sucesso e mensagem

## Como Usar

1. Iniciar o servidor:
   ```bash
   python exemplo_servico_thrift.py servidor
   ```

2. Em outro terminal, iniciar o cliente:
   ```bash
   python exemplo_servico_thrift.py cliente
   ```

O cliente irá executar uma série de chamadas RPC para demonstrar o funcionamento do serviço.