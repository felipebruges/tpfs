FactoryBot.define do
  factory :client do
    first_names { Faker::Name.first_name }
    last_names  { Faker::Name.last_name }
    email       { Faker::Internet.email }
    document_id { Faker::Number.number }
  end
end
