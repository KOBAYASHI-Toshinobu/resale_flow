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

ActiveRecord::Schema[8.1].define(version: 2025_12_13_030105) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "item_attribute_definitions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.bigint "item_kind_id", null: false
    t.jsonb "properties", default: {}
    t.uuid "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id", "item_kind_id"], name: "index_item_attribute_definitions_on_tenant_id_and_item_kind_id", unique: true
  end

  create_table "item_attribute_values", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "item_attribute_definition_id", null: false
    t.bigint "item_id", null: false
    t.jsonb "properties", default: {}, null: false
    t.uuid "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["item_attribute_definition_id"], name: "index_item_attribute_values_on_item_attribute_definition_id"
    t.index ["item_id"], name: "index_item_attribute_values_on_item_id"
  end

  create_table "item_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "name", limit: 20, null: false
    t.text "note"
    t.integer "order_num", default: 0, null: false
    t.uuid "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["order_num"], name: "index_item_categories_on_order_num"
    t.index ["tenant_id", "name"], name: "index_item_categories_on_tenant_id_and_name", unique: true
  end

  create_table "item_kinds", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.bigint "item_category_id", null: false
    t.string "name", limit: 20, null: false
    t.text "note"
    t.integer "order_num", default: 0, null: false
    t.uuid "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["item_category_id"], name: "index_item_kinds_on_item_category_id"
    t.index ["order_num"], name: "index_item_kinds_on_order_num"
    t.index ["tenant_id", "name"], name: "index_item_kinds_on_tenant_id_and_name", unique: true
  end

  create_table "items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "item_kind_id", null: false
    t.string "item_no", limit: 30, null: false
    t.string "name"
    t.uuid "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["item_kind_id"], name: "index_items_on_item_kind_id"
    t.index ["name"], name: "index_items_on_name"
    t.index ["tenant_id", "item_no"], name: "index_items_on_tenant_id_and_item_no", unique: true
  end

  create_table "tenants", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "external_id", null: false
    t.string "name", null: false
    t.string "subdomain", null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_tenants_on_deleted_at"
    t.index ["external_id"], name: "index_tenants_on_external_id", unique: true
    t.index ["name"], name: "index_tenants_on_name", unique: true
    t.index ["subdomain"], name: "index_tenants_on_subdomain", unique: true
  end

  add_foreign_key "item_attribute_values", "item_attribute_definitions"
  add_foreign_key "item_attribute_values", "items"
  add_foreign_key "item_kinds", "item_categories"
  add_foreign_key "items", "item_kinds"
end
