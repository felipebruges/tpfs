class Trainer < ApplicationRecord
  include AppUser
  devise :database_authenticatable, :recoverable, :rememberable, :validatable

  has_many :clients
  # has_many :training_sessions
  # has_many :assessments
  has_many :trainer_references, inverse_of: :trainer, dependent: :destroy
  accepts_nested_attributes_for :trainer_references,
                                reject_if: :all_blank,
                                allow_destroy: true

  validate :family_and_personal_references

  private

  def family_and_personal_references
    if trainer_references.select{ |ref| ref.family? }.size == 0 ||
       trainer_references.select{ |ref| ref.personal? }.size == 0
      errors.add(:base, 'Se necesita al menos una referencia personal y familiar')
    end
  end
end
