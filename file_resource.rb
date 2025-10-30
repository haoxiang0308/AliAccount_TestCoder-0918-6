# Recurso Chef para gestionar archivos
file '/tmp/example.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef.'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end