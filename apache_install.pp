# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Allow HTTP and HTTPS through firewall (if using ufw)
  exec { 'allow_apache':
    command     => '/usr/sbin/ufw allow "Apache Full"',
    onlyif      => '/usr/sbin/ufw status | grep -q "Apache Full"',
    require     => Package['apache2'],
    notify      => Service['apache2'],
  }
}

include apache_install