class ChangeTrainerAssociationsToUser < ActiveRecord::Migration[5.2]
  def change
    remove_column :clients, :trainer_id, :integer

    remove_column :trainer_references, :trainer_id, :integer
    add_reference :trainer_references, :user, index: true, foreign_key: true

    remove_column :training_session_plans, :trainer_id, :integer
    add_reference :training_session_plans, :user, index: true, foreign_key: true
  end
end
