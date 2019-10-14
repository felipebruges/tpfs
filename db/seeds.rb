unless AdminUser.find_by(email: 'admin@trilogycolombia.com')
  AdminUser.create!(
    first_names: 'Admin',
    last_names: 'Default',
    email: 'admin@trilogycolombia.com',
    password: 'password'
  )
  puts 'admin@trilogycolombia.com AdminUser created.'
end
