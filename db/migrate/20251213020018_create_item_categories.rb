class CreateItemCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :item_categories do |t|
      t.string :name,           null: false, index: { unique: true }, limit: 20
      t.text :note
      t.integer :order_num,     null: false, default: 0, index: true
      t.datetime :deleted_at

      t.timestamps
    end
  end
end
