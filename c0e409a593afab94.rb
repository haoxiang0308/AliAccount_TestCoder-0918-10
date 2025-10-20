# Chef recipe to install git package

package 'git' do
  action :install
end

# Additional metadata
name 'install_git'
description 'Installs git package'
version '1.0.0'