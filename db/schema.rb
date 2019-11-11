# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2019_11_11_164108) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "admin_users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admin_users_on_reset_password_token", unique: true
  end

  create_table "assessments", force: :cascade do |t|
    t.bigint "client_id"
    t.string "author_type"
    t.bigint "author_id"
    t.bigint "training_session_id"
    t.string "title"
    t.text "description", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_assessments_on_author_type_and_author_id"
    t.index ["client_id"], name: "index_assessments_on_client_id"
    t.index ["training_session_id"], name: "index_assessments_on_training_session_id"
  end

  create_table "clients", force: :cascade do |t|
    t.string "first_names", null: false
    t.string "last_names", null: false
    t.string "email", null: false
    t.string "document_id", null: false
    t.string "phone"
    t.string "health_provider"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "trainer_id"
    t.index ["document_id"], name: "index_clients_on_document_id", unique: true
    t.index ["email"], name: "index_clients_on_email", unique: true
    t.index ["trainer_id"], name: "index_clients_on_trainer_id"
  end

  create_table "trainer_references", force: :cascade do |t|
    t.bigint "trainer_id"
    t.string "first_names", null: false
    t.string "last_names", null: false
    t.string "phone", null: false
    t.integer "kind", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["trainer_id"], name: "index_trainer_references_on_trainer_id"
  end

  create_table "trainers", force: :cascade do |t|
    t.string "email", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "first_names", null: false
    t.string "last_names", null: false
    t.string "document_id", null: false
    t.string "phone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document_id"], name: "index_trainers_on_document_id", unique: true
    t.index ["email"], name: "index_trainers_on_email", unique: true
    t.index ["reset_password_token"], name: "index_trainers_on_reset_password_token", unique: true
  end

  create_table "training_session_plans", force: :cascade do |t|
    t.string "reference", null: false
    t.bigint "client_id"
    t.bigint "trainer_id"
    t.date "expires_on", null: false
    t.boolean "active", default: false
    t.integer "training_sessions_limit", null: false
    t.integer "training_sessions_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_training_session_plans_on_client_id"
    t.index ["reference"], name: "index_training_session_plans_on_reference", unique: true
    t.index ["trainer_id"], name: "index_training_session_plans_on_trainer_id"
  end

  create_table "training_sessions", force: :cascade do |t|
    t.bigint "training_session_plan_id"
    t.datetime "date_and_time", null: false
    t.boolean "attendance"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["training_session_plan_id"], name: "index_training_sessions_on_training_session_plan_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "first_names", default: "", null: false
    t.string "last_names", default: "", null: false
    t.integer "role", default: 0
    t.string "document_id", default: "", null: false
    t.string "phone"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "assessments", "clients"
  add_foreign_key "assessments", "training_sessions"
  add_foreign_key "clients", "trainers"
  add_foreign_key "trainer_references", "trainers"
  add_foreign_key "training_session_plans", "clients"
  add_foreign_key "training_session_plans", "trainers"
  add_foreign_key "training_sessions", "training_session_plans"
end
