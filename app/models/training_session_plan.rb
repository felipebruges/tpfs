# == Schema Information
#
# Table name: training_session_plans
#
#  id                      :bigint           not null, primary key
#  reference               :string           not null
#  client_id               :bigint
#  expires_on              :date             not null
#  active                  :boolean          default(FALSE)
#  training_sessions_limit :integer          not null
#  training_sessions_count :integer          default(0)
#  created_at              :datetime         not null
#  updated_at              :datetime         not null
#  user_id                 :bigint
#

class TrainingSessionPlan < ApplicationRecord
  include BelongsToTrainer

  belongs_to :client
  has_many :training_sessions, inverse_of: :training_session_plan, dependent: :destroy
  accepts_nested_attributes_for :training_sessions,
                                reject_if: :all_blank,
                                allow_destroy: true

  validates_presence_of :reference, :expires_on, :training_sessions_limit
  validates_uniqueness_of :reference
  validates :training_sessions_limit, numericality: { greater_than: 0 }
  validate :expires_on_not_in_past
  validate :training_sessions_over_limit

  before_save :update_active_state_by_number_of_sessions

  scope :active, -> { where(active: true) }

  def sessions
    training_sessions
  end

  def expires_on_with_format
    plan_date_format(expires_on)
  end

  def expires_on_short_format
    I18n.localize(expires_on, format: '%d/%^b/%Y')
  end

  def expires_on_long_format
    I18n.localize(expires_on, format: '%d / %^B / %Y')
  end

  def activate!
    update_column :active, true
  end

  def deactivate!
    update_column :active, false
  end

  def sessions_complete?
    training_sessions_limit == training_sessions_count
  end

  def sessions_expired?
    sessions.map(&:date_and_time).all?{ |date_and_time| date_and_time.past? }
  end

  def create_ics
    ical = Icalendar::Calendar.new
    sessions.each_with_index do |session, index|
      event = ical.event
      event.dtstart = Icalendar::Values::DateTime.new(session.date_and_time)
      event.summary = "#{reference}: Sesión ##{index + 1}"
    end
    ical.publish
    ical.to_ical
  end

  private

  def expires_on_not_in_past
    return unless expires_on.present? && expires_on_changed?
    if expires_on.past?
      errors.add(:expires_on, 'no es fecha válida')
    end
  end

  def training_sessions_over_limit
    return unless training_sessions_limit
    if sessions.size > training_sessions_limit
      errors.add(:base, 'Número de sesiones sobrepasa el límite')
    end
  end

  def update_active_state_by_number_of_sessions
    self.active = sessions.any?
  end

  def plan_date_format(date)
    return nil unless date
    date.strftime('%d/%B/%Y')
  end
end
