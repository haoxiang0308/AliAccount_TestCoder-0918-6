import json
import random
import string
import os


def save_user_data(user_dict, directory="./"):
    """
    Manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: diretório atual)
    
    Returns:
        str: Nome do arquivo gerado
    """
    # Verifica se o diretório existe
    if not os.path.exists(directory):
        os.makedirs(directory)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    filepath = os.path.join(directory, random_filename)
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário salvos em: {filepath}")
    return random_filename


def add_user_data(user_dict, key, value):
    """
    Adiciona ou atualiza um par chave-valor no dicionário de dados do usuário.
    
    Args:
        user_dict (dict): Dicionário existente com dados do usuário
        key (str): Chave para o novo dado
        value: Valor para o novo dado
    
    Returns:
        dict: Dicionário atualizado
    """
    user_dict[key] = value
    return user_dict


def get_user_data(filepath):
    """
    Lê os dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho para o arquivo JSON
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        user_data = json.load(file)
    return user_data


# Exemplo de uso
if __name__ == "__main__":
    # Cria um dicionário com dados de exemplo
    user_data = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    print("Dados do usuário antes de salvar:")
    print(user_data)
    
    # Salva os dados em um arquivo com nome aleatório
    filename = save_user_data(user_data)
    
    # Demonstração de como ler os dados novamente
    loaded_data = get_user_data(filename)
    print("\nDados carregados do arquivo:")
    print(loaded_data)
    
    # Demonstração de como adicionar/atualizar dados
    updated_user_data = add_user_data(user_data, "profissao", "Desenvolvedor")
    print("\nDados atualizados:")
    print(updated_user_data)
    
    # Salva os dados atualizados em outro arquivo com nome aleatório
    new_filename = save_user_data(updated_user_data)