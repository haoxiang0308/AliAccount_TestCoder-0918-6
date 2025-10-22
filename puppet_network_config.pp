class puppet {
  # Network configuration using Puppet
  
  # Example: Configure a network interface
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet/network/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }
  
  # Install necessary network tools
  package { 'net-tools':
    ensure => installed,
  }
  
  # Example: Manage a network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => File['/etc/network/interfaces'],
  }
  
  # Execute command to restart networking if configuration changes
  exec { 'restart-networking':
    command     => '/sbin/ifdown --force eth0 && /sbin/ifup eth0',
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
}