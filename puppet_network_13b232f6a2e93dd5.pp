# Puppet class for network configuration
class puppet_network_config {
  # Define network interface configuration parameters
  $interface = $facts['networking']['primary']
  $ip_address = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']
  $dns_servers = $facts['networking']['dns']['nameservers']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    require => Package['bind9'],
  }

  # Install required packages
  package { ['network-manager', 'net-tools']:
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [Package['network-manager'], File["/etc/network/interfaces.d/${interface}"]],
  }

  # Define firewall rules if needed
  firewall { '100 allow http':
    dport => 80,
    proto => tcp,
    action => accept,
  }

  firewall { '101 allow https':
    dport => 443,
    proto => tcp,
    action => accept,
  }
}

# Define a defined type for configuring individual network interfaces
define network::interface (
  String $ip,
  String $netmask = '255.255.255.0',
  Boolean $manage_route = true,
  String $gateway = undef,
) {
  # Interface configuration
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('puppet_network_config/custom_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Optionally manage default route
  if $manage_route and $gateway {
    file { '/etc/network/interfaces.d/gateway':
      ensure  => file,
      content => "up route add default gw ${gateway}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
}