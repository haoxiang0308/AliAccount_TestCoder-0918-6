# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = undef,
  $dhcp = true

  # Configure network interface
  if $ip_address and $netmask {
    # Static IP configuration
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/network_interface.erb'),
    }
  } elsif $dhcp == true {
    # DHCP configuration
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/network_interface_dhcp.erb'),
    }
  }

  # Configure default gateway if specified
  if $gateway {
    file_line { 'default_gateway':
      ensure => present,
      path   => '/etc/sysconfig/network',
      match  => '^GATEWAY=',
      line   => "GATEWAY=${gateway}",
    }
  }

  # Configure DNS servers if specified
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp('puppet_network_config/resolv.conf.epp'),
    }
  }

  # Service to restart networking if configuration changes
  exec { 'restart_network':
    command     => '/sbin/service network restart',
    refreshonly => true,
    onlyif      => '/bin/test -f /etc/sysconfig/network-scripts/ifcfg-${interface}',
    subscribe   => [
      File["/etc/sysconfig/network-scripts/ifcfg-${interface}"],
      File['/etc/resolv.conf'],
      File['/etc/sysconfig/network'],
    ],
  }
}

# Define resource for additional network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask,
  $gateway = undef,
  $onboot = 'yes',
  $bootproto = 'static'
) {
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/secondary_interface.epp'),
  }
}