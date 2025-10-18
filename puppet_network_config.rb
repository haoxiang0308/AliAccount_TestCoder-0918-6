# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  $network_interface = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  
  # Configure network interface
  define network_interface(
    $interface,
    $ip,
    $netmask,
    $gateway,
    $dns_servers = []
  ) {
    # Create network configuration file
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('network/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Configure DNS servers
    file { '/etc/resolv.conf':
      ensure  => file,
      content => template('network/resolv.conf.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
  
  # Main network configuration
  network_interface { $network_interface:
    interface   => $network_interface,
    ip          => $ip_address,
    netmask     => $netmask,
    gateway     => $gateway,
    dns_servers => $dns_servers,
  }
  
  # Configure hostname
  define set_hostname($hostname) {
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Update hosts file
    host { $hostname:
      ip => $ip_address,
    }
  }
  
  # Method to apply network configuration
  define apply_network_config() {
    exec { 'apply_network_config':
      command     => '/sbin/ifup ${network_interface}',
      refreshonly => true,
    }
  }
}