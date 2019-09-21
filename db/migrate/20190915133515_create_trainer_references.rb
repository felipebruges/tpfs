class CreateTrainerReferences < ActiveRecord::Migration[5.2]
  def change
    create_table :trainer_references do |t|
      t.references :trainer, foreign_key: true
      t.string :first_names, null: false
      t.string :last_names, null: false
      t.string :phone, null: false
      t.integer :kind, null: false, default: 0

      t.timestamps
    end
  end
end
