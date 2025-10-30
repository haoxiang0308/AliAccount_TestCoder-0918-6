# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = false
) {
  
  # Configure network interface
  if $ip_address and $netmask and !$dhcp {
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # If DHCP is enabled, create appropriate configuration
  if $dhcp {
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Configure routing if gateway is specified
  if $gateway {
    exec { "add_gateway_${interface}":
      command     => "/sbin/ip route add default via ${gateway}",
      path        => ['/bin', '/sbin', '/usr/bin', '/usr/sbin'],
      refreshonly => true,
    }
  }

  # Configure DNS servers
  if $dns_servers {
    file_line { 'configure_dns_servers':
      ensure => present,
      path   => '/etc/resolv.conf',
      match  => '^nameserver',
      line   => $dns_servers.map |$dns| { "nameserver ${dns}" }.join("\n"),
    }
  }

  # Install required network packages
  package { ['net-tools', 'network-manager', 'resolvconf']:
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      Package['net-tools'],
      Package['network-manager'],
    ],
  }
}

# Define a network interface resource type
define puppet_network_config::interface(
  $ipaddress,
  $netmask,
  $gateway = undef,
  $method = 'static'
) {
  # Create network interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => inline_template("
auto <%= @name %>
iface <%= @name %> inet <%= @method %>
    address <%= @ipaddress %>
    netmask <%= @netmask %>
<% if @gateway -%>
    gateway <%= @gateway %>
<% end -%>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}