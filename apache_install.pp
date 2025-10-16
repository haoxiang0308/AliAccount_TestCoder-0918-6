# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure    => running,
    enable    => true,
    require   => Package['apache2'],
  }

  # Allow Apache through firewall (if iptables is used)
  exec { 'allow_apache_firewall':
    command     => '/usr/sbin/iptables -I INPUT -p tcp --dport 80 -j ACCEPT',
    onlyif      => '/usr/sbin/iptables -L INPUT | grep -q "tcp dpt:80"',
    require     => Package['apache2'],
    notify      => Service['apache2'],
  }
}

# Include the class
include apache_install