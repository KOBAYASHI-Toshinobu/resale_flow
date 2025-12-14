class CreateItemAttributeDefinitions < ActiveRecord::Migration[8.1]
  def change
    create_table :item_attribute_definitions do |t|
      t.uuid :tenant_id, null: false
      t.bigint :item_kind_id, null: false
      t.jsonb :properties, default: {}
      t.datetime :deleted_at

      t.timestamps
    end

    add_index :item_attribute_definitions, [:tenant_id, :item_kind_id], unique: true
  end
end
