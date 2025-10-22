# Puppet manifest to install Apache web server

class apache_setup {
  # Install Apache package
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  # Ensure Apache service is running and enabled
  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Create a basic index.html file
  file { '/var/www/html/index.html':
    ensure  => file,
    content => "<html><body><h1>Hello from Puppet-managed Apache!</h1></body></html>",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => [Package['apache2'], Service['apache2']],
  }
}

# Apply the class
include apache_setup