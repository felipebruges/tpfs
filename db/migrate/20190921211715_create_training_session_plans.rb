class CreateTrainingSessionPlans < ActiveRecord::Migration[5.2]
  def change
    create_table :training_session_plans do |t|
      t.string :reference, null: false
      t.references :client, foreign_key: true
      t.references :trainer, foreign_key: true
      t.date :expires_on, null: false
      t.boolean :active, default: false
      t.integer :training_sessions_limit, null: false
      t.integer :training_sessions_count, default: 0

      t.timestamps
    end

    add_index :training_session_plans, :reference, unique: true
  end
end
