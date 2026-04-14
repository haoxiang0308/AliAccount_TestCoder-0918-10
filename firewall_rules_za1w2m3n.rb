#
# Cookbook:: firewall
# Recipe:: default
# Description: Configure firewall rules using iptables
#

default_action :nothing

# Install iptables package
package 'iptables' do
  action :install
end

# Enable IPv4 forwarding if needed
sysctl 'net.ipv4.ip_forward' do
  value '1'
  action :create
end

# Flush existing rules and set default policies
execute 'flush-iptables-rules' do
  command 'iptables -F && iptables -X && iptables -t nat -F && iptables -t nat -X'
  not_if { node['firewall']['skip_flush'] == true }
  action :run
end

# Set default chain policies
execute 'set-default-policies' do
  command 'iptables -P INPUT DROP && iptables -P FORWARD DROP && iptables -P OUTPUT ACCEPT'
  action :run
end

# Allow loopback interface
execute 'allow-loopback' do
  command 'iptables -A INPUT -i lo -j ACCEPT && iptables -A OUTPUT -o lo -j ACCEPT'
  action :run
end

# Allow established and related connections
execute 'allow-established' do
  command 'iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT'
  action :run
end

# Allow SSH (port 22)
execute 'allow-ssh' do
  command 'iptables -A INPUT -p tcp --dport 22 -j ACCEPT'
  only_if { node['firewall']['allow_ssh'] != false }
  action :run
end

# Allow HTTP (port 80)
execute 'allow-http' do
  command 'iptables -A INPUT -p tcp --dport 80 -j ACCEPT'
  only_if { node['firewall']['allow_http'] != false }
  action :run
end

# Allow HTTPS (port 443)
execute 'allow-https' do
  command 'iptables -A INPUT -p tcp --dport 443 -j ACCEPT'
  only_if { node['firewall']['allow_https'] != false }
  action :run
end

# Allow ICMP (ping)
execute 'allow-icmp' do
  command 'iptables -A INPUT -p icmp --icmp-type echo-request -j ACCEPT'
  only_if { node['firewall']['allow_icmp'] != false }
  action :run
end

# Drop invalid packets
execute 'drop-invalid' do
  command 'iptables -A INPUT -m state --state INVALID -j DROP'
  action :run
end

# Log dropped packets (optional)
execute 'log-dropped' do
  command 'iptables -A INPUT -j LOG --log-prefix "IPTABLES-DROPPED: " --log-level 4'
  only_if { node['firewall']['enable_logging'] == true }
  action :run
end

# Save iptables rules (Debian/Ubuntu)
execute 'save-iptables-debian' do
  command 'iptables-save > /etc/iptables/rules.v4'
  platform_family 'debian'
  action :run
end

# Save iptables rules (RHEL/CentOS)
execute 'save-iptables-rhel' do
  command 'service iptables save'
  platform_family 'rhel'
  action :run
end
