user 'testuser' do
  comment 'Test User'
  uid 1001
  gid 'users'
  home '/home/testuser'
  shell '/bin/bash'
  password ''
  action [:create, :manage]
end
