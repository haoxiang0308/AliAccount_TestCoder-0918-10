# Chef recipe to install a package
package 'git' do
  action :install
end

# Example of installing multiple packages
%w[curl wget vim].each do |pkg|
  package pkg do
    action :install
  end
end