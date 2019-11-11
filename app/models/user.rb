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
#  role                   :integer          default("user")
#  document_id            :string           default(""), not null
#  phone                  :string
#

class User < ApplicationRecord
  include AppPerson
  devise :database_authenticatable, :recoverable, :rememberable, :validatable
  has_many :assessments, as: :author

  enum role: { user: 0, trainer: 1 }

  def self.roles_for_select
    [
      ['Usuario', 0],
      ['Entrenador', 1]
    ]
  end

  ### === Trainer ==== ###

  # has_many :clients
  # has_many :training_session_plans
  # has_many :assessments, as: :author
  # has_many :trainer_references, inverse_of: :trainer, dependent: :destroy
  # accepts_nested_attributes_for :trainer_references,
  #                               reject_if: :all_blank,
  #                               allow_destroy: true

  # validates_presence_of :document_id
  # validates_uniqueness_of :document_id
  # validate :family_and_personal_references

  # before_create :format_document_id

  # def references
  #   trainer_references
  # end

  # private

  # def format_document_id
  #   return if document_id.blank?
  #   self.document_id = document_id.squish
  # end

  # def family_and_personal_references
  #   if references.select{ |ref| ref.family? }.size == 0 ||
  #      references.select{ |ref| ref.personal? }.size == 0
  #     errors.add(:base, 'Se necesita al menos una referencia personal y familiar')
  #   end
  # end
end
