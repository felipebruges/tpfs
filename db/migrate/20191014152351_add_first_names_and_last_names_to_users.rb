class AddFirstNamesAndLastNamesToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :first_names, :string, default: ''
    add_column :users, :last_names, :string, default: ''
    change_column_null :users, :first_names, false
    change_column_null :users, :last_names, false
  end
end
