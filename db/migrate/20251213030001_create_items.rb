class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.references :item_kind, null: false, foreign_key: true
      t.string :item_no,    null: false, index: { unique: true }, limit: 30
      t.string :name

      t.timestamps
    end

    add_index :items, :name
  end
end
