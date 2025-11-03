# Gerenciador de Dados de Usuário

Este projeto contém uma função Python que manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.

## Funcionalidades

- `save_user_data(user_dict, directory="./")`: Manipula um dicionário contendo dados de usuário e salva em um arquivo JSON com nome aleatório
- `add_user_data(user_dict, key, value)`: Adiciona ou atualiza um par chave-valor no dicionário de dados do usuário
- `get_user_data(filepath)`: Lê os dados de usuário de um arquivo JSON

## Como usar

```python
# Exemplo de uso
user_data = {
    "nome": "João Silva",
    "idade": 30,
    "email": "joao.silva@example.com",
    "cidade": "São Paulo"
}

# Salva os dados em um arquivo com nome aleatório
filename = save_user_data(user_data)
print(f"Dados salvos em: {filename}")

# Atualiza os dados
updated_user_data = add_user_data(user_data, "profissao", "Desenvolvedor")

# Salva os dados atualizados
new_filename = save_user_data(updated_user_data)
```

## Características

- Gera nomes de arquivos aleatórios com 10 caracteres alfanuméricos
- Salva os dados em formato JSON com indentação para melhor leitura
- Permite especificar o diretório de salvamento
- Inclui tratamento de erro para criação de diretórios
- Suporta caracteres especiais nos dados (devido ao parâmetro `ensure_ascii=False`)