class CreateItemCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :item_categories do |t|
      t.uuid :tenant_id,        null: false
      t.string :name,           null: false, limit: 20
      t.text :note
      t.integer :order_num,     null: false, default: 0, index: true
      t.datetime :deleted_at

      t.timestamps
    end

    add_index :item_categories, [:tenant_id, :name], unique: true
  end
end
