class CreateTenants < ActiveRecord::Migration[8.1]
  def change
    create_table :tenants, id: :uuid do |t|
      t.string :name, null: false
      t.string :subdomain, null: false
      t.string :external_id, null: false
      t.datetime :deleted_at

      t.timestamps
    end

    add_index :tenants, :name, unique: true
    add_index :tenants, :subdomain, unique: true
    add_index :tenants, :external_id, unique: true
    add_index :tenants, :deleted_at
  end
end
