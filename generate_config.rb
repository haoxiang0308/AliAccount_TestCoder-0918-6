#!/usr/bin/env ruby

# Script para simular a geração de arquivo de configuração com template do Chef

require 'securerandom'

# Simular algumas variáveis do node do Chef
node = {
  'hostname' => 'example-host',
  'ipaddress' => '192.168.1.100',
  'app_password' => 'supersecret123'
}

# Ler o template
template_content = File.read('/workspace/chef_cookbook/templates/config.erb')

# Substituir variáveis no template (simplificação básica do que o Chef faz)
processed_content = template_content.gsub('<%= node[\'hostname\'] %>', node['hostname'])
                                  .gsub('<%= node[\'ipaddress\'] %>', node['ipaddress'])
                                  .gsub('<%= node[\'app_password\'] || \'default_password\' %>', node['app_password'])
                                  .gsub('<%= Time.now %>', Time.now.to_s)

# Gerar nome aleatório para o arquivo de saída
random_suffix = SecureRandom.hex(8)
output_filename = "/workspace/generated_config_#{random_suffix}.conf"

# Escrever o arquivo de configuração
File.write(output_filename, processed_content)

puts "Arquivo de configuração gerado com nome aleatório: #{output_filename}"
puts "Conteúdo do arquivo:"
puts File.read(output_filename)