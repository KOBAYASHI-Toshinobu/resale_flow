class CreateItemKinds < ActiveRecord::Migration[8.1]
  def change
    create_table :item_kinds do |t|
      t.uuid :tenant_id,      null: false
      t.references :item_category, null: false, foreign_key: true, index: true
      t.string :name,         null: false, limit: 20
      t.text :note
      t.integer :order_num,   null: false, default: 0, index: true
      t.datetime :deleted_at

      t.timestamps
    end
    add_index :item_kinds, [:tenant_id, :name], unique: true
  end
end
