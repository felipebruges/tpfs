module BelongsToTrainer
  extend ActiveSupport::Concern
  included do
    belongs_to :user
    validate :user_is_trainer

    def trainer
      user
    end

    private

    def user_is_trainer
      errors.add(:user, 'necesita ser Entrenador') unless user && user.trainer?
    end
  end
end
