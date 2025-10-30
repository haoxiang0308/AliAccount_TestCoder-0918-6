#!/usr/bin/env python3

# Script para simular a geração de arquivo de configuração com template do Chef

import random
import string
import os
from datetime import datetime

# Simular algumas variáveis do node do Chef
node = {
    'hostname': 'example-host',
    'ipaddress': '192.168.1.100',
    'app_password': 'supersecret123'
}

# Ler o template
with open('/workspace/chef_cookbook/templates/config.erb', 'r') as f:
    template_content = f.read()

# Substituir variáveis no template (simplificação básica do que o Chef faz)
processed_content = template_content.replace('<%= node[\'hostname\'] %>', node['hostname'])
processed_content = processed_content.replace('<%= node[\'ipaddress\'] %>', node['ipaddress'])
processed_content = processed_content.replace('<%= node[\'app_password\'] || \'default_password\' %>', node['app_password'])
processed_content = processed_content.replace('<%= Time.now %>', str(datetime.now()))

# Gerar nome aleatório para o arquivo de saída
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
output_filename = f"/workspace/generated_config_{random_suffix}.conf"

# Escrever o arquivo de configuração
with open(output_filename, 'w') as f:
    f.write(processed_content)

print(f"Arquivo de configuração gerado com nome aleatório: {output_filename}")
print("Conteúdo do arquivo:")
with open(output_filename, 'r') as f:
    print(f.read())