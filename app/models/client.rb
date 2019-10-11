# == Schema Information
#
# Table name: clients
#
#  id              :bigint           not null, primary key
#  first_names     :string           not null
#  last_names      :string           not null
#  email           :string           not null
#  document_id     :string           not null
#  phone           :string
#  health_provider :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  trainer_id      :bigint
#

class Client < ApplicationRecord
  include AppUser

  belongs_to :trainer, optional: true
  has_many :assessments, as: :author
  has_many :training_session_plans
end
