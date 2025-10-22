# Recipe to install a package using Chef
# This recipe installs the 'curl' package as an example

package 'curl' do
  action :install
end

# You can replace 'curl' with any package name you want to install
# For example, to install 'git', change the line to:
# package 'git' do
#   action :install
# end