# Puppet manifest to install Nginx server

class nginx_install {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure    => running,
    enable    => true,
    require   => Package['nginx'],
    subscribe => Package['nginx'],
  }

  # Basic configuration file for nginx
  file { '/etc/nginx/sites-available/default':
    ensure  => file,
    content => '# Basic Nginx configuration
server {
    listen 80;
    server_name localhost;

    location / {
        root /var/www/html;
        index index.html index.htm;
    }
}',
    require => Package['nginx'],
    notify  => Service['nginx'],
  }
}

# Apply the class
include nginx_install