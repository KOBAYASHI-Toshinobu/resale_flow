class CreateItemKinds < ActiveRecord::Migration[8.1]
  def change
    create_table :item_kinds do |t|
      t.references :item_category, null: false, foreign_key: true, index: true
      t.string :name,         null: false, index: { unique: true }, limit: 20
      t.text :note
      t.integer :order_num,   null: false, default: 0, index: true
      t.datetime :deleted_at

      t.timestamps
    end
  end
end
