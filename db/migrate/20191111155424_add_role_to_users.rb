class AddRoleToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :role, :integer, default: 0 # { user: 0, trainer: 1 }
  end
end
