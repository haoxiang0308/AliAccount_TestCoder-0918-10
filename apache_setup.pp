# This Puppet manifest installs the Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Basic firewall rule to allow HTTP traffic (adjust as needed)
  # This assumes you're using iptables or a similar firewall module
  # exec { 'allow_http':
  #   command => '/sbin/iptables -A INPUT -p tcp --dport 80 -j ACCEPT',
  #   onlyif  => '/sbin/iptables -C INPUT -p tcp --dport 80 -j ACCEPT || exit 1',
  #   require => Package['apache2'],
  # }
}

# Apply the class
include apache_install