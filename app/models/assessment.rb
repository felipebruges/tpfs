# == Schema Information
#
# Table name: assessments
#
#  id                  :bigint           not null, primary key
#  client_id           :bigint
#  author_type         :string
#  author_id           :bigint
#  training_session_id :bigint
#  title               :string
#  description         :text             not null
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#

class Assessment < ApplicationRecord
  belongs_to :client
  belongs_to :author, polymorphic: true
  belongs_to :training_session, optional: true

  validates_presence_of :title, :description

  def session
    training_session
  end
end
