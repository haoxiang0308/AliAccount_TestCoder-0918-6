class puppet {
  # Network configuration using Puppet
  
  # Example: Configure network interface
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet/network/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart-network'],
  }

  # Example: Install necessary network packages
  package { ['net-tools', 'iproute2', 'network-manager']:
    ensure => installed,
  }

  # Example: Restart network service after changes
  exec { 'restart-network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Example: Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver 8.8.8.8\nnameserver 8.8.4.4\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Example: Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => $facts['hostname'],
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}