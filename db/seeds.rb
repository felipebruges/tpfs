unless AdminUser.find_by(email: 'admin@trilogycolombia.com')
  AdminUser.create!(
    email: 'admin@trilogycolombia.com',
    password: 'password'
  )
  puts 'admin@trilogycolombia.com AdminUser created.'
end
