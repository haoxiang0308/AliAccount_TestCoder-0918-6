# Puppet class for network configuration
class Puppet {
  # Parameters for network configuration
  $interface = 'eth0'
  $ip_address = '10.0.0.100'
  $subnet_mask = '255.255.255.0'
  $default_gateway = '10.0.0.1'
  $dns_server_1 = '8.8.8.8'
  $dns_server_2 = '8.8.4.4'
  
  # Define network configuration resource
  define network_config(
    $interface,
    $ip_address,
    $subnet_mask,
    $gateway,
    $dns_servers
  ) {
    # Configure the network interface
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      content => "DEVICE=${interface}\nBOOTPROTO=static\nIPADDR=${ip_address}\nNETMASK=${subnet_mask}\nGATEWAY=${gateway}\nDNS1=${dns_servers[0]}\nDNS2=${dns_servers[1]}\nONBOOT=yes\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Configure DNS settings
    file { '/etc/resolv.conf':
      ensure  => file,
      content => "nameserver ${dns_servers[0]}\nnameserver ${dns_servers[1]}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
  
  # Apply the network configuration
  network_config { 'main_network_config':
    interface   => $interface,
    ip_address  => $ip_address,
    subnet_mask => $subnet_mask,
    gateway     => $default_gateway,
    dns_servers => [$dns_server_1, $dns_server_2],
  }
  
  # Restart network service to apply changes
  exec { 'restart_network':
    command     => '/etc/init.d/network restart',
    refreshonly => true,
    subscribe   => File["/etc/sysconfig/network-scripts/ifcfg-${interface}"],
  }
}