class CreateItemAttributeValues < ActiveRecord::Migration[8.1]
  def change
    create_table :item_attribute_values do |t|
      t.uuid :tenant_id, null: false
      t.references :item, null: false, foreign_key: true
      t.references :item_attribute_definition, null: false, foreign_key: true
      t.jsonb :properties, null: false, default: {}

      t.timestamps
    end
  end
end
