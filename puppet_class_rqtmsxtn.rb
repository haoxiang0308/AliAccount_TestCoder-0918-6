# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  $interface = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '1.1.1.1']
  
  # Define a network configuration function
  define configure_interface(
    $interface_name,
    $address,
    $netmask,
    $gateway,
    $dns_servers
  ) {
    # Configure the network interface
    file { "/etc/network/interfaces.d/${interface_name}":
      ensure  => file,
      content => template('puppet/network/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['puppet'],
    }
    
    # Set up DNS configuration
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('puppet/network/resolv.conf.epp',
        { 'dns_servers' => $dns_servers }
      ),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
  
  # Main network configuration
  configure_interface { 'main_network':
    interface_name => $interface,
    address        => $ip_address,
    netmask        => $netmask,
    gateway        => $gateway,
    dns_servers    => $dns_servers,
  }
  
  # Define hostname configuration
  define set_hostname($hostname) {
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    host { $hostname:
      ip       => $ip_address,
      provider => 'hosts',
    }
  }
  
  # Function to restart network service
  define restart_network_service() {
    exec { 'restart_network':
      command     => '/bin/systemctl restart networking',
      onlyif      => '/bin/systemctl status networking',
      refreshonly => true,
    }
  }
}