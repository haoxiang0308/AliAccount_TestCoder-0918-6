# Clase Puppet para gestionar usuarios del sistema
class user_management {

  # Parámetro para definir usuarios a gestionar
  $users = {}

  # Iterar sobre cada usuario definido en el hash
  create_resources('user', $users)

  # Ejemplo de usuarios a crear (esto normalmente se definiría externamente)
  # user { 'john':
  #   ensure => present,
  #   uid    => 1001,
  #   gid    => 1001,
  #   home   => '/home/john',
  #   shell  => '/bin/bash',
  # }
  # 
  # user { 'jane':
  #   ensure => present,
  #   uid    => 1002,
  #   gid    => 1002,
  #   home   => '/home/jane',
  #   shell  => '/bin/bash',
  # }
}

# Define un tipo personalizado para usuarios con configuración estándar
define managed_user(
  $uid = undef,
  $gid = undef,
  $home = "/home/${name}",
  $shell = '/bin/bash',
  $groups = [],
  $comment = "${name} user account",
  $managehome = true,
  $password = '*'
) {
  user { $name:
    ensure     => present,
    uid        => $uid,
    gid        => $gid,
    home       => $home,
    shell      => $shell,
    groups     => $groups,
    comment    => $comment,
    managehome => $managehome,
    password   => $password,
  }

  # Crear directorio home si no existe
  exec { "create_home_${name}":
    command => "/bin/mkdir -p ${home}",
    onlyif  => "/bin/test ! -d ${home}",
    require => User[$name],
  }

  # Establecer permisos adecuados para el directorio home
  exec { "set_home_perms_${name}":
    command => "/bin/chown -R ${name}:${name} ${home}",
    onlyif  => "/bin/test -d ${home}",
    require => Exec["create_home_${name}"],
  }
}