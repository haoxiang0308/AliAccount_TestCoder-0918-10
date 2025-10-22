# Chef Recipe for Installing a Package
#
# This recipe installs a package using the package resource

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# You can also specify a package version if needed
# package 'nginx' do
#   version '1.14.0'
#   action :install
# end

# Notify a service to restart if the package is updated
package 'apache2' do
  action :install
  notifies :restart, 'service[apache2]', :delayed
end

# Handle different platforms
case node['platform_family']
when 'debian'
  package 'apt-transport-https' do
    action :install
  end
when 'rhel', 'fedora'
  package 'epel-release' do
    action :install
  end
end