# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Example: Configure network interface
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/network_interface.erb'),
    require => Package['network-scripts'],
    notify  => Service['network'],
  }

  # Example: Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/resolv.conf.erb'),
  }

  # Manage network service
  service { 'network':
    ensure  => running,
    enable  => true,
    require => [File["/etc/sysconfig/network-scripts/ifcfg-${interface}"], File['/etc/resolv.conf']],
  }

  # Example: Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "${facts['hostname']}\n",
  }

  # Example: Configure hosts file
  host { $facts['hostname']:
    ip => $ip_address,
  }
}

# Define resource for managing individual network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask,
  $gateway = undef,
  $onboot = 'yes',
  $type = 'Ethernet'
) {
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interface.erb'),
    notify  => Service['network'],
  }
}