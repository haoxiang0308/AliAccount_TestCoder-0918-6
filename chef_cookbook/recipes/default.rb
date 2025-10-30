# Recipe para gerar arquivo de configuração com nome aleatório usando template

# Gerar um nome aleatório para o arquivo de saída
random_name = "/tmp/config_#{rand(36**8).to_s(36)}.conf"

# Usar o template para gerar o arquivo de configuração
template random_name do
  source 'config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    # Definindo algumas variáveis que podem ser usadas no template
    custom_var: 'example_value'
  )
  action :create
end

# Exibir o nome do arquivo gerado
ruby_block 'show_output_file' do
  block do
    puts "Arquivo de configuração gerado: #{random_name}"
  end
  action :run
end