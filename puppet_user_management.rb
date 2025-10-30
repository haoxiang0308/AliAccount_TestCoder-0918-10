class Puppet
  def initialize
    @users = {}
  end

  # Crear un nuevo usuario
  def create_user(username, password = nil, options = {})
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    user_data = {
      username: username,
      password: password,
      home_dir: options[:home_dir] || "/home/#{username}",
      shell: options[:shell] || "/bin/bash",
      groups: options[:groups] || [],
      created_at: Time.now
    }

    @users[username] = user_data
    puts "Usuario #{username} creado exitosamente."
    true
  end

  # Eliminar un usuario
  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Listar todos los usuarios
  def list_users
    if @users.empty?
      puts "No hay usuarios registrados."
    else
      puts "Usuarios registrados:"
      @users.each do |username, data|
        puts "  - #{username} (Home: #{data[:home_dir]}, Shell: #{data[:shell]})"
      end
    end
  end

  # Verificar si un usuario existe
  def user_exists?(username)
    @users.key?(username)
  end

  # Obtener información de un usuario
  def get_user_info(username)
    if @users.key?(username)
      @users[username]
    else
      nil
    end
  end

  # Añadir un usuario a un grupo
  def add_user_to_group(username, group)
    if @users.key?(username)
      unless @users[username][:groups].include?(group)
        @users[username][:groups] << group
        puts "Usuario #{username} añadido al grupo #{group}."
      else
        puts "Usuario #{username} ya pertenece al grupo #{group}."
      end
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  # Cambiar la shell de un usuario
  def change_user_shell(username, new_shell)
    if @users.key?(username)
      @users[username][:shell] = new_shell
      puts "Shell del usuario #{username} cambiada a #{new_shell}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("juan", "password123", home_dir: "/home/juan", shell: "/bin/bash", groups: ["sudo", "users"])
  puppet.create_user("ana", "password456", home_dir: "/home/ana", shell: "/bin/zsh")
  puppet.create_user("pedro", nil, home_dir: "/home/pedro")
  
  # Listar usuarios
  puppet.list_users
  
  # Añadir usuario a grupo
  puppet.add_user_to_group("pedro", "users")
  
  # Cambiar shell
  puppet.change_user_shell("ana", "/bin/bash")
  
  # Verificar existencia de usuario
  puts "¿Existe el usuario juan? #{puppet.user_exists?('juan')}"
  
  # Obtener información de un usuario
  info = puppet.get_user_info("ana")
  puts "Información de ana: #{info}" if info
end