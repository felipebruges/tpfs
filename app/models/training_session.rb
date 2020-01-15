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
  has_many :assessments, dependent: :destroy

  ATTENDANCE_OPTIONS = [['Sí asistió', true], ['No asistió', false]]

  validates_presence_of :date_and_time
  validate :date_and_time_in_range

  scope :pending, -> { where('date_and_time > ?', Time.current) }
  scope :past, -> { where('date_and_time <= ?', Time.current) }

  def plan
    training_session_plan
  end

  def date_and_time_with_format
    session_datetime_format(date_and_time)
  end

  def default_date_and_time_with_format
    return session_datetime_format(1.day.from_now) if last_session_nil_or_passed?
    session_datetime_format(last_saved_session.date_and_time + 1.day)
  end

  def date
    date_format = '%d %B (%A)'
    date_format += ' %Y' unless date_and_time.year == Time.current.year
    I18n.localize(date_and_time, format: date_format).titleize
  end

  def time
    date_and_time.strftime('%I:%M %p')
  end

  def reference
    "Sesión ##{build_index} (#{plan.reference})"
  end

  def reference_short
    "##{build_index} #{plan.reference}"
  end

  # THIS IS DIRTY AND LAZY !!!
  def build_index
    index = 0
    plan.sessions.each do |sess|
      index += 1
      break if sess == self
    end
    index
  end

  private

  def session_datetime_format(datetime)
    return nil unless datetime
    datetime.strftime('%A %d/%B/%Y %I:%M %p')
  end

  def last_saved_session
    @last_saved_session ||= plan.sessions.reject(&:new_record?).last
  end

  def last_session_nil_or_passed?
    last_saved_session.present? ? last_saved_session.date_and_time.past? : true
  end

  def date_and_time_in_range
    return unless date_and_time.present? && date_and_time_changed?
    lower_limit = last_session_nil_or_passed? ? Time.current : last_saved_session.date_and_time
    unless (lower_limit..plan.expires_on).include?(date_and_time)
      errors.add(:date_and_time, 'no válida')
    end
  end
end
