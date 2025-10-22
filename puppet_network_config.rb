# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  attr_accessor :interface, :ip_address, :netmask, :gateway, :dns_servers

  def initialize(interface = 'eth0', ip_address = nil, netmask = nil, gateway = nil, dns_servers = [])
    @interface = interface
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
    @dns_servers = dns_servers
  end

  # Method to configure network interface
  def configure_interface
    puts "Configuring network interface: #{@interface}"
    puts "IP Address: #{@ip_address}"
    puts "Netmask: #{@netmask}"
    puts "Gateway: #{@gateway}"
    puts "DNS Servers: #{@dns_servers.join(', ')}"
    
    # In a real implementation, this would apply the network configuration
    # For example, it might write to network configuration files or execute system commands
  end

  # Method to validate IP address format
  def valid_ip?(ip)
    ip.match?(/\A(\d{1,3}\.){3}\d{1,3}\z/) && 
    ip.split('.').all? { |octet| octet.to_i >= 0 && octet.to_i <= 255 }
  end

  # Method to save configuration to a file
  def save_config(filename)
    config_content = <<~CONFIG
      # Network Configuration
      Interface: #{@interface}
      IP Address: #{@ip_address}
      Netmask: #{@netmask}
      Gateway: #{@gateway}
      DNS Servers: #{@dns_servers.join(', ')}
    CONFIG
    
    File.write(filename, config_content)
    puts "Configuration saved to #{filename}"
  end

  # Method to load configuration from a file
  def load_config(filename)
    if File.exist?(filename)
      content = File.read(filename)
      # In a real implementation, this would parse the file and set the attributes
      puts "Configuration loaded from #{filename}"
      puts content
    else
      puts "Configuration file #{filename} does not exist"
    end
  end
}

# Example usage:
# network_config = Puppet.new('eth0', '192.168.1.100', '255.255.255.0', '192.168.1.1', ['8.8.8.8', '8.8.4.4'])
# network_config.configure_interface
# network_config.save_config('network_config.txt')