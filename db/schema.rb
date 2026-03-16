# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_09_171309) do
  create_table "clients", force: :cascade do |t|
    t.text "address"
    t.string "contact_email"
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "phone"
    t.string "tin"
    t.datetime "updated_at", null: false
    t.string "vrn"
  end

  create_table "engagements", force: :cascade do |t|
    t.integer "client_id", null: false
    t.string "code"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "engagement_type"
    t.decimal "fees_charged"
    t.decimal "reimbursement_billed"
    t.integer "sequence_number"
    t.integer "start_year"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_engagements_on_client_id"
  end

  add_foreign_key "engagements", "clients"
end
