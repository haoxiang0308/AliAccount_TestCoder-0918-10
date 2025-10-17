# Chef recipe for installing a package

package 'curl' do
  action :install
end

# Additional example with conditional installation
package 'git' do
  action :install
  not_if 'which git'
end

# Example with specific version
# package 'nginx' do
#   version '1.18.0'
#   action :install
# end