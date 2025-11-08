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

ActiveRecord::Schema[8.1].define(version: 2024_11_07_053545) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "articles", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.boolean "published", default: true
    t.string "slug", null: false
    t.text "summary"
    t.string "title", null: false
    t.string "topic"
    t.datetime "updated_at", null: false
    t.index ["published"], name: "index_articles_on_published"
    t.index ["slug"], name: "index_articles_on_slug", unique: true
    t.index ["topic"], name: "index_articles_on_topic"
  end

  create_table "calls", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "duration"
    t.text "notes"
    t.string "phone_number", null: false
    t.boolean "picked_up", default: false
    t.integer "status", default: 0
    t.string "twilio_sid"
    t.datetime "updated_at", null: false
    t.index ["phone_number"], name: "index_calls_on_phone_number"
    t.index ["status"], name: "index_calls_on_status"
    t.index ["twilio_sid"], name: "index_calls_on_twilio_sid"
  end
end
