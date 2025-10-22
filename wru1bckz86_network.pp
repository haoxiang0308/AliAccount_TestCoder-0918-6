# Puppet class for network configuration
class network (
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install network tools package
  package { 'network-manager':
    ensure => installed,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network/resolv_conf.epp', {
      servers => $dns_servers,
    }),
    require => Package['net-tools'],
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    mode    => '0644',
  }

  # Network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/resolv.conf'],
    ],
  }
}

# Define resource for individual network interface configuration
define network::interface(
  $ip_address,
  $netmask = '255.255.255.0',
  $gateway = undef,
  $method = 'static'
) {
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('network/custom_interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}