# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network settings
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
  
  # Set static IP configuration
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    content => "DEVICE=${interface}\nBOOTPROTO=static\nIPADDR=${ip_address}\nNETMASK=${netmask}\nGATEWAY=${gateway}\nDNS1=${dns_servers[0]}\nDNS2=${dns_servers[1]}\nONBOOT=yes\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-scripts'],
    notify  => Service['network'],
  }
  
  # Configure DNS resolution
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
  
  # Ensure network service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [File["/etc/network/interfaces.d/${interface}"], File["/etc/sysconfig/network-scripts/ifcfg-${interface}"]],
  }
  
  # Install necessary network packages
  package { ['network-manager', 'network-scripts']:
    ensure => installed,
  }
}

# Define a network interface resource type
define puppet_network_config::interface(
  $ip_address,
  $netmask = '255.255.255.0',
  $gateway = undef,
  $onboot = 'yes',
  $type = 'Ethernet'
) {
  # Create interface configuration file
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    content => "DEVICE=${name}\nTYPE=${type}\nBOOTPROTO=static\nIPADDR=${ip_address}\nNETMASK=${netmask}\n${empty($gateway) ? '' : "GATEWAY=${gateway}\n"}ONBOOT=${onboot}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Service['network'],
  }
}