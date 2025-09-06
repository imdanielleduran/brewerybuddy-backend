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

ActiveRecord::Schema[7.2].define(version: 2025_09_06_053631) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "beers", force: :cascade do |t|
    t.bigint "brewery_id", null: false
    t.string "name"
    t.integer "style", default: 116, null: false
    t.decimal "abv", precision: 4, scale: 2
    t.decimal "ibu", precision: 6, scale: 2
    t.text "description"
    t.integer "likes_count", default: 0, null: false
    t.integer "favorites_count", default: 0, null: false
    t.integer "ratings_count", default: 0, null: false
    t.integer "comments_count", default: 0, null: false
    t.string "icon"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["brewery_id"], name: "index_beers_on_brewery_id"
  end

  create_table "breweries", force: :cascade do |t|
    t.bigint "owner_id"
    t.string "name", null: false
    t.text "about"
    t.integer "likes_count", default: 0, null: false
    t.integer "favorites_count", default: 0, null: false
    t.integer "ratings_count", default: 0, null: false
    t.integer "comments_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "external_source", default: "open_brewery_db", null: false
    t.string "external_id"
    t.string "phone"
    t.string "website_url"
    t.string "brewery_type"
    t.string "street"
    t.string "city"
    t.string "region"
    t.string "postal_code"
    t.string "country"
    t.decimal "lat", precision: 10, scale: 6
    t.decimal "lng", precision: 10, scale: 6
    t.index ["external_source", "external_id"], name: "idx_breweries_source_id", unique: true
    t.index ["owner_id"], name: "index_breweries_on_owner_id"
  end

  create_table "comments", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "target_type", null: false
    t.bigint "target_id", null: false
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["target_type", "target_id"], name: "index_comments_on_target"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "events", force: :cascade do |t|
    t.string "eventable_type", null: false
    t.bigint "eventable_id", null: false
    t.string "title"
    t.text "description"
    t.datetime "starts_at"
    t.datetime "ends_at"
    t.string "external_source"
    t.string "external_id"
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["eventable_type", "eventable_id"], name: "index_events_on_eventable"
  end

  create_table "favorites", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "target_type", null: false
    t.bigint "target_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["target_type", "target_id"], name: "index_favorites_on_target"
    t.index ["user_id"], name: "index_favorites_on_user_id"
  end

  create_table "food_trucks", force: :cascade do |t|
    t.bigint "owner_id", null: false
    t.string "name", null: false
    t.text "about"
    t.integer "likes_count", default: 0, null: false
    t.integer "favorites_count", default: 0, null: false
    t.integer "ratings_count", default: 0, null: false
    t.integer "comments_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["owner_id"], name: "index_food_trucks_on_owner_id"
  end

  create_table "likes", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "target_type", null: false
    t.bigint "target_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["target_type", "target_id"], name: "index_likes_on_target"
    t.index ["user_id"], name: "index_likes_on_user_id"
  end

  create_table "locations", force: :cascade do |t|
    t.string "locatable_type", null: false
    t.bigint "locatable_id", null: false
    t.string "street"
    t.string "city"
    t.string "region"
    t.string "postal_code"
    t.decimal "lat", precision: 10, scale: 6
    t.decimal "lng", precision: 10, scale: 6
    t.datetime "starts_at"
    t.datetime "ends_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locatable_type", "locatable_id"], name: "index_locations_on_locatable"
  end

  create_table "menu_items", force: :cascade do |t|
    t.bigint "menu_id", null: false
    t.bigint "beer_id", null: false
    t.string "name", null: false
    t.text "description"
    t.integer "price_cents"
    t.string "currency", default: "USD"
    t.integer "size_ml"
    t.integer "size_oz"
    t.boolean "available", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["beer_id"], name: "index_menu_items_on_beer_id"
    t.index ["menu_id"], name: "index_menu_items_on_menu_id"
  end

  create_table "menus", force: :cascade do |t|
    t.string "menuable_type", null: false
    t.bigint "menuable_id", null: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["menuable_type", "menuable_id"], name: "index_menus_on_menuable"
  end

  create_table "ratings", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "target_type", null: false
    t.bigint "target_id", null: false
    t.integer "score"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["target_type", "target_id"], name: "index_ratings_on_target"
    t.index ["user_id"], name: "index_ratings_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "jti", default: "", null: false
    t.string "name"
    t.integer "role", default: 0, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "beers", "breweries"
  add_foreign_key "breweries", "users", column: "owner_id"
  add_foreign_key "comments", "users"
  add_foreign_key "favorites", "users"
  add_foreign_key "food_trucks", "users", column: "owner_id"
  add_foreign_key "likes", "users"
  add_foreign_key "menu_items", "beers"
  add_foreign_key "menu_items", "menus"
  add_foreign_key "ratings", "users"
end
