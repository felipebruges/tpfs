class CreateAssessments < ActiveRecord::Migration[5.2]
  def change
    create_table :assessments do |t|
      t.references :client, foreign_key: true
      t.references :author, polymorphic: true, index: true
      t.references :training_session, foreign_key: true
      t.string :title
      t.text :description, null: false

      t.timestamps
    end
  end
end
