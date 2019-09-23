class CreateTrainingSessions < ActiveRecord::Migration[5.2]
  def change
    create_table :training_sessions do |t|
      t.references :training_session_plan, foreign_key: true
      t.datetime :date_and_time, null: false
      t.boolean :attendance

      t.timestamps
    end
  end
end
