// Definição do serviço Thrift com métodos de RPC

// Definição de tipos
struct Usuario {
  1: i32 id,
  2: string nome,
  3: string email
}

struct MensagemResposta {
  1: bool sucesso,
  2: string mensagem
}

// Definição do serviço
service ServicoExemplo {
  // Método para obter um usuário pelo ID
  Usuario obterUsuario(1: i32 id_usuario),
  
  // Método para criar um novo usuário
  MensagemResposta criarUsuario(1: Usuario usuario),
  
  // Método para atualizar um usuário existente
  MensagemResposta atualizarUsuario(1: Usuario usuario),
  
  // Método para deletar um usuário
  MensagemResposta deletarUsuario(1: i32 id_usuario),
  
  // Método simples de exemplo
  string saudacao(1: string nome),
  
  // Método que retorna uma lista de strings
  list<string> obterListaExemplo()
}