# Chef recipe to create a user

user 'myuser' do
  comment 'My User'
  uid 1001
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$hashed$example'  # This is a placeholder hash
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/myuser' do
  owner 'myuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end