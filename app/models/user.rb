# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  reset_password_token   :string
#  reset_password_sent_at :datetime
#  remember_created_at    :datetime
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#  first_names            :string           default(""), not null
#  last_names             :string           default(""), not null
#

class User < ApplicationRecord
  include AppPerson
  devise :database_authenticatable, :recoverable, :rememberable, :validatable
  has_many :assessments, as: :author
end
