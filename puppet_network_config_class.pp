# Puppet class for network configuration
class puppet_network_config (
  String $interface = $title,
  Optional[String] $ipaddress = undef,
  Optional[String] $netmask = undef,
  Optional[String] $gateway = undef,
  Enum['present', 'absent'] $ensure = 'present',
  Boolean $onboot = true,
  String $bootproto = 'static',
  String $domain = $facts['networking']['domain'],
  Array[String] $dns_servers = $facts['resolvers']['nameserver'],
) {
    # Define network interface configuration
    if $ipaddress {
      # Configure static IP address
      file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
        ensure  => $ensure,
        path    => "/etc/sysconfig/network-scripts/ifcfg-${interface}",
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => template('puppet_network_config/network_interface.erb'),
      }
    } else {
      # Use DHCP configuration
      file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
        ensure  => $ensure,
        path    => "/etc/sysconfig/network-scripts/ifcfg-${interface}",
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => template('puppet_network_config/network_interface_dhcp.erb'),
      }
    }

    # Configure DNS settings
    if $dns_servers {
      file { '/etc/resolv.conf':
        ensure  => $ensure,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => template('puppet_network_config/resolv.conf.erb'),
      }
    }

    # Configure hostname
    file { '/etc/hostname':
      ensure  => $ensure,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => "${interface}.example.com\n",
    }

    # Configure default route if gateway is specified
    if $gateway {
      file { '/etc/sysconfig/network':
        ensure  => $ensure,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => "GATEWAY=${gateway}\n",
      }
    }

    # Ensure network service is running
    service { 'network':
      ensure  => running,
      enable  => true,
      require => [File["/etc/sysconfig/network-scripts/ifcfg-${interface}"]],
    }
}

# Define a defined type for additional network configuration
define puppet_network_config::route (
  $destination,
  $gateway,
  $interface = $name,
  $ensure = 'present',
) {
  file { "/etc/sysconfig/network-scripts/route-${interface}":
    ensure  => $ensure,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "${destination} via ${gateway} dev ${interface}\n",
  }
}

# Define a defined type for DNS configuration
define puppet_network_config::dns (
  $nameservers = [],
  $search = [],
  $ensure = 'present',
) {
  file { '/etc/resolv.conf':
    ensure  => $ensure,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/resolv.conf.epp'),
  }
}