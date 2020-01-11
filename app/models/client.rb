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
#

class Client < ApplicationRecord
  include AppPerson

  has_many :assessments, dependent: :destroy
  has_many :training_session_plans

  validates_presence_of :document_id
  validates_uniqueness_of :document_id

  before_create :format_document_id

  def plans
    training_session_plans
  end

  def sessions
    TrainingSession.where(id: plans.flat_map(&:sessions).pluck(:id))
  end

  def reference
    full_name
  end

  private

  def format_document_id
    return if document_id.blank?
    self.document_id = document_id.squish
  end
end
