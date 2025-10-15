# A simple Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# You can add more packages as needed
# Example:
# package 'vim' do
#   action :install
# end