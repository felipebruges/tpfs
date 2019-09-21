# frozen_string_literal: true

class DeviseCreateTrainers < ActiveRecord::Migration[5.2]
  def change
    create_table :trainers do |t|
      ## Database authenticatable
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""

      ## Recoverable
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at

      ## Rememberable
      t.datetime :remember_created_at

      t.string :first_names, null: false
      t.string :last_names,  null: false
      t.string :email,       null: false
      t.string :document_id, null: false
      t.string :phone

      t.timestamps null: false
    end

    add_index :trainers, :email,                unique: true
    add_index :trainers, :reset_password_token, unique: true
    add_index :trainers, :document_id,          unique: true
  end
end
