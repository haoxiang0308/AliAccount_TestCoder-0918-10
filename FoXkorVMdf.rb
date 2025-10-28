# Chef recipe to create a user
user 'example_user' do
  comment 'Example User'
  uid 1234
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$1$hashed$Password123'
  action [:create, :manage]
end