FactoryBot.define do
  factory :trainer do
    first_names { Faker::Name.first_name }
    last_names  { Faker::Name.last_name }
    email       { Faker::Internet.email }
    document_id { Faker::Number.number }
    password    { 'password' }
  end
end
