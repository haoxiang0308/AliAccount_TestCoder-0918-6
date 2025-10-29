# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = true
) {
  
  # Configure network interface
  if $ip_address and $netmask {
    # Static IP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      require => Package['net-tools'],
      notify  => Exec['restart_network'],
    }
  } elsif $dhcp == true {
    # DHCP configuration (default)
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      require => Package['net-tools'],
      notify  => Exec['restart_network'],
    }
  }

  # Configure DNS servers if provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('puppet_network_config/resolv.conf.epp'),
      require => Package['net-tools'],
    }
  }

  # Set default gateway if provided
  if $gateway {
    file { '/etc/network/interfaces.d/gateway':
      ensure  => file,
      content => epp('puppet_network_config/gateway.epp'),
      require => Package['net-tools'],
      notify  => Exec['restart_network'],
    }
  }

  # Package needed for network tools
  package { 'net-tools':
    ensure => installed,
  }

  # Command to restart network
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }
}

# Define resource for managing individual network interfaces
define puppet_network_interface(
  String $ipaddress,
  String $netmask,
  Boolean $dhcp = false,
  Optional[String] $gateway = undef
) {
  # Create interface configuration file
  if $dhcp {
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      require => Package['net-tools'],
      notify  => Exec["restart_interface_${name}"],
    }
  } else {
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => epp('puppet_network_config/static_interface.epp'),
      require => Package['net-tools'],
      notify  => Exec["restart_interface_${name}"],
    }
  }

  # Command to restart specific interface
  exec { "restart_interface_${name}":
    command     => "/sbin/ifdown ${name} && /sbin/ifup ${name}",
    refreshonly => true,
  }
}