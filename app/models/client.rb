class Client < ApplicationRecord
  include AppUser

  belongs_to :trainer, optional: true
  # has_many :training_sessions
  # has_many :assessments
end
