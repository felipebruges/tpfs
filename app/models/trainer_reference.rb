# == Schema Information
#
# Table name: trainer_references
#
#  id          :bigint           not null, primary key
#  first_names :string           not null
#  last_names  :string           not null
#  phone       :string           not null
#  kind        :integer          default("family"), not null
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  user_id     :bigint
#

class TrainerReference < ApplicationRecord
  include BelongsToTrainer

  enum kind: { family: 0, personal: 1 }
  KIND_OPTIONS = [['Familiar', 'family'], ['Personal', 'personal']]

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
