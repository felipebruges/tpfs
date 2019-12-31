# == Schema Information
#
# Table name: assessments
#
#  id                  :bigint           not null, primary key
#  client_id           :bigint
#  training_session_id :bigint
#  title               :string
#  description         :text             not null
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  user_id             :bigint
#

class Assessment < ApplicationRecord
  belongs_to :user
  belongs_to :client, optional: true
  belongs_to :training_session, optional: true

  validates_presence_of :user, :title, :description

  def author
    user
  end

  def assessed
    training_session.present? ? training_session : client
  end

  def created_at_with_format
    format_year_op = created_at.year == Time.current.year ? '%d/%^b' : '%d/%^b/%Y'
    I18n.localize(created_at, format: format_year_op)
  end

  def created_at_with_format_and_time
    format_year_op = created_at.year == Time.current.year ? '%d/%^b %I:%M %p' : '%d/%^b/%Y %I:%M %p'
    I18n.localize(created_at, format: format_year_op)
  end

  def updated_at_with_format
    format_year_op = created_at.year == Time.current.year ? '%d/%^b %I:%M %p' : '%d/%^b/%Y %I:%M %p'
    I18n.localize(created_at, format: format_year_op)
  end
end
