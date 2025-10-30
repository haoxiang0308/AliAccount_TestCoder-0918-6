import json
import random
import string
import os


def save_user_data(user_data, base_filename="user_data"):
    """
    Manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        base_filename (str): Nome base para o arquivo (padrão: "user_data")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Verifica se user_data é um dicionário
    if not isinstance(user_data, dict):
        raise ValueError("user_data deve ser um dicionário")
    
    # Gera um nome de arquivo aleatório
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    filename = f"{base_filename}_{random_string}.json"
    
    # Caminho completo do arquivo
    filepath = os.path.join(os.getcwd(), filename)
    
    # Salva os dados no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário contendo os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def update_user_data(filepath, new_data):
    """
    Atualiza dados de usuário em um arquivo existente.
    
    Args:
        filepath (str): Caminho do arquivo a ser atualizado
        new_data (dict): Novos dados a serem adicionados ou atualizados
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    # Carrega os dados existentes
    try:
        with open(filepath, 'r', encoding='utf-8') as file:
            existing_data = json.load(file)
    except FileNotFoundError:
        existing_data = {}
    
    # Atualiza os dados com os novos valores
    existing_data.update(new_data)
    
    # Salva os dados atualizados
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(existing_data, file, ensure_ascii=False, indent=4)
    
    return filepath


# Exemplo de uso
if __name__ == "__main__":
    # Dados do usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Salva os dados do usuário em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    print(f"Dados do usuário salvos em: {saved_file}")
    
    # Carrega os dados do arquivo
    loaded_data = load_user_data(saved_file)
    print(f"Dados carregados: {loaded_data}")
    
    # Atualiza os dados do usuário
    update_user_data(saved_file, {"idade": 31, "novo_campo": "valor adicionado"})
    updated_data = load_user_data(saved_file)
    print(f"Dados atualizados: {updated_data}")
    
    # Remove o arquivo criado no exemplo
    os.remove(saved_file)
    print(f"Arquivo {saved_file} removido após o teste.")