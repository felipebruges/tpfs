class CreateClients < ActiveRecord::Migration[5.2]
  def change
    create_table :clients do |t|
      t.string :first_names, null: false
      t.string :last_names, null: false
      t.string :email, null: false
      t.string :document_id, null: false
      t.string :phone
      t.string :health_provider

      t.timestamps
    end

    add_index :clients, :email, unique: true
    add_index :clients, :document_id, unique: true
  end
end
