class ChangeDocumentIdFromUsers < ActiveRecord::Migration[5.2]
  def change
    remove_column :users, :document_id, :string
    add_column :users, :document_id, :string
    add_index :users, :document_id, unique: true, where: 'document_id IS NOT NULL'
  end
end
