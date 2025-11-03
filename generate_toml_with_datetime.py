#!/usr/bin/env python3
"""
Script para gerar um arquivo TOML com um valor datetime para marcar o tempo de configuração
e salvar esse arquivo com um nome aleatório.
"""

import tomli_w
import datetime
import secrets
import string
import os


def generate_random_filename(length=12, extension='.toml'):
    """Gera um nome de arquivo aleatório."""
    alphabet = string.ascii_letters + string.digits
    random_name = ''.join(secrets.choice(alphabet) for _ in range(length))
    return random_name + extension


def create_toml_with_datetime():
    """Cria um arquivo TOML com um valor datetime."""
    # Obtém o datetime atual
    current_datetime = datetime.datetime.now(datetime.timezone.utc)
    
    # Cria um dicionário com o datetime
    data = {
        'config_time': current_datetime
    }
    
    # Gera um nome de arquivo aleatório
    random_filename = generate_random_filename()
    
    # Escreve o arquivo TOML
    with open(random_filename, 'wb') as f:
        tomli_w.dump(data, f)
    
    print(f"Arquivo TOML criado: {random_filename}")
    print(f"Data e hora de configuração: {current_datetime}")
    
    return random_filename


if __name__ == "__main__":
    create_toml_with_datetime()