class UpdateAssessments < ActiveRecord::Migration[5.2]
  def change
    remove_foreign_key :assessments, :clients
    remove_foreign_key :assessments, :training_sessions

    remove_column :assessments, :author_id, :integer
    remove_column :assessments, :author_type, :string

    add_reference :assessments, :user, index: true, foreign_key: true
  end
end
