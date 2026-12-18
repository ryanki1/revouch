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

ActiveRecord::Schema[8.1].define(version: 2026_12_17_100100) do
  create_table "gift_card_notifications", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "merchant_id", null: false
    t.string "value_mode", default: "any", null: false
    t.integer "exact_cents"
    t.integer "min_cents"
    t.integer "max_cents"
    t.boolean "once_only", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["merchant_id"], name: "index_gift_card_notifications_on_merchant_id"
    t.index ["user_id", "merchant_id"], name: "index_gift_card_notifications_on_user_id_and_merchant_id", unique: true
    t.index ["user_id"], name: "index_gift_card_notifications_on_user_id"
  end

  create_table "gift_card_sales", force: :cascade do |t|
    t.integer "merchant_id", null: false
    t.integer "balance_cents"
    t.integer "offer_cents"
    t.string "seller_name"
    t.string "seller_email"
    t.string "status", default: "draft", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["merchant_id"], name: "index_gift_card_sales_on_merchant_id"
  end

  create_table "merchants", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.decimal "offer_rate", precision: 4, scale: 2
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "unconfirmed_email"
    t.boolean "newsletter_opt_in", default: false, null: false
    t.boolean "informational_opt_in", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "gift_card_notifications", "merchants"
  add_foreign_key "gift_card_notifications", "users"
  add_foreign_key "gift_card_sales", "merchants"
end
