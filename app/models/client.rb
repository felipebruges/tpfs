class Client < ApplicationRecord
  # belongs_to :trainer
  # has_many :training_sessions
  # has_many :assessments

  validates_presence_of :first_names, :last_names, :email, :document_id
  validates_uniqueness_of :email, :document_id
  validates_format_of :email, with: Devise.email_regexp

  before_create :format_attributes

  def full_name
    "#{first_names} #{last_names}"
  end

  private

  def format_attributes
    return if first_names.blank? || last_names.blank? || document_id.blank?
    self.first_names = first_names.squish.downcase.titleize
    self.last_names = last_names.squish.downcase.titleize
    self.document_id = document_id.squish
  end
end
