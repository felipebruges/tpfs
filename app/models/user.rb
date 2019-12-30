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
#  phone                  :string
#  document_id            :string
#

class User < ApplicationRecord
  include AppPerson

  devise :database_authenticatable, :recoverable, :rememberable, :validatable
  has_many :assessments, as: :author

  enum role: { user: 0, trainer: 1 }

  ROLES_FOR_SELECT = [['Usuario', 0], ['Entrenador', 1]]

  ########### ########### ########### === Trainer ==== ########### ########### ###########

  has_many :training_session_plans
  has_many :assessments
  has_many :trainer_references, dependent: :destroy
  accepts_nested_attributes_for :trainer_references,
                                reject_if: :all_blank,
                                allow_destroy: true

  validates_uniqueness_of :document_id, allow_blank: true
  validate :presence_of_document_id_for_trainers
  validate :family_and_personal_references

  before_create :format_document_id

  def references
    trainer_references
  end

  private

  def family_and_personal_references
    if references.select{ |ref| ref.family? }.size == 0 ||
       references.select{ |ref| ref.personal? }.size == 0
      errors.add(:base, 'Se necesita al menos una referencia personal y familiar')
    end
  end

  def presence_of_document_id_for_trainers
    if document_id.blank? && trainer?
      errors.add(:document_id, 'no puede estar en blanco')
    end
  end

  def format_document_id
    return if document_id.blank?
    self.document_id = document_id.squish
  end
end
