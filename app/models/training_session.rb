# == Schema Information
#
# Table name: training_sessions
#
#  id                       :bigint           not null, primary key
#  training_session_plan_id :bigint
#  date_and_time            :datetime         not null
#  attendance               :boolean
#  created_at               :datetime         not null
#  updated_at               :datetime         not null
#

class TrainingSession < ApplicationRecord
  belongs_to :training_session_plan, counter_cache: true
  validates_presence_of :date_and_time

  def plan
    training_session_plan
  end

  def date_and_time_with_format
    session_datetime_format(date_and_time)
  end

  def default_date_and_time_with_format
    if plan.sessions.last.present?
      session_datetime_format(plan.sessions.last.date_and_time + 1.day)
    else
      session_datetime_format(1.day.from_now)
    end
  end

  def date
    date_format = '%B %e (%A)'
    date_format += ' %Y' unless date_and_time.year == Time.current.year
    date_and_time.strftime(date_format)
  end

  def time
    date_and_time.strftime('%I:%M %p')
  end

  private

  def session_datetime_format(datetime)
    return nil unless datetime
    datetime.strftime('%A %d/%b/%Y %I:%M %p')
  end
end
