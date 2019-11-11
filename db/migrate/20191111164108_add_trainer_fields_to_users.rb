class AddTrainerFieldsToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :document_id, :string, default: ''
    change_column_null :users, :document_id, false
    add_column :users, :phone, :string
  end
end
