class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.uuid :tenant_id,    null: false
      t.references :item_kind, null: false, foreign_key: true
      t.string :item_no,    null: false, limit: 30
      t.string :name

      t.timestamps
    end

    add_index :items, :name
    add_index :items, [:tenant_id, :item_no], unique: true
  end
end
