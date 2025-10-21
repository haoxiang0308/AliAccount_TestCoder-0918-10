# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $::networking['primary_interface'] ? {
    undef => 'eth0',
    default => $::networking['primary_interface']
  }
  
  # Network configuration parameters
  $ipaddress = $::ipaddress
  $netmask = $::netmask
  $gateway = $::networking['primary_gateway'] ? {
    undef => '192.168.1.1',
    default => $::networking['primary_gateway']
  }
  
  # Set network interface configuration
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }
  
  # Install required packages
  package { ['net-tools', 'iproute2']:
    ensure => installed,
  }
  
  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/bin/systemctl restart networking',
    refreshonly => true,
  }
  
  # DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    require => Package['net-tools'],
  }
  
  # Hostname configuration
  file { '/etc/hostname':
    ensure  => file,
    content => $::hostname,
    mode    => '0644',
    owner   => 'root',
    group   => 'root',
  }
  
  # Hosts file configuration
  host { $::hostname:
    ip => $ipaddress,
  }
}

# Define a network interface resource type
define network_interface(
  String $ip,
  String $netmask,
  Optional[String] $gateway = undef,
  Boolean $enable = true
) {
  # Interface configuration
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('puppet_network_config/custom_interface.erb'),
    mode    => '0644',
    owner   => 'root',
    group   => 'root',
  }
  
  # Enable or disable interface
  exec { "ifup-${name}":
    command     => "/sbin/ifup ${name}",
    onlyif      => "/bin/test ${enable} = true",
    refreshonly => true,
  }
  
  exec { "ifdown-${name}":
    command     => "/sbin/ifdown ${name}",
    onlyif      => "/bin/test ${enable} = false",
    refreshonly => true,
  }
}