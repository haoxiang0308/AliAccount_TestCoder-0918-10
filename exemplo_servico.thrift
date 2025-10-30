// Exemplo de definição de serviço Thrift
namespace java com.exemplo.servico
namespace py exemplo.servico

// Definição de um tipo de dado exemplo
struct Usuario {
  1: i32 id,
  2: string nome,
  3: string email
}

// Definição de exceção
exception UsuarioNaoEncontrado {
  1: string mensagem
}

// Definição do serviço com métodos de RPC
service ServicoUsuarios {
  // Método para obter um usuário pelo ID
  Usuario obterUsuario(1: i32 id) throws (1: UsuarioNaoEncontrado usuarioNaoEncontrado),
  
  // Método para criar um novo usuário
  bool criarUsuario(1: Usuario usuario),
  
  // Método para atualizar um usuário existente
  bool atualizarUsuario(1: Usuario usuario) throws (1: UsuarioNaoEncontrado usuarioNaoEncontrado),
  
  // Método para deletar um usuário
  bool deletarUsuario(1: i32 id) throws (1: UsuarioNaoEncontrado usuarioNaoEncontrado),
  
  // Método para obter lista de todos os usuários
  list<Usuario> listarUsuarios(),
  
  // Método simples de ping para testar conexão
  string ping()
}