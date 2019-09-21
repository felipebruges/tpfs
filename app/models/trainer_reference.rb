class TrainerReference < ApplicationRecord
  belongs_to :trainer
  enum kind: { family: 0, personal: 1 }
  def self.kind_options() [['Familiar', 'family'], ['Personal', 'personal']] end

  validates_presence_of :kind, :first_names, :last_names, :phone
  before_create :format_attributes

  def full_name
    "#{first_names} #{last_names}"
  end

  private

  def format_attributes
    return if first_names.blank? || last_names.blank?
    self.first_names = first_names.squish.downcase.titleize
    self.last_names = last_names.squish.downcase.titleize
  end
end
