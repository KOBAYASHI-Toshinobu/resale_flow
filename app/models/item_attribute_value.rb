class ItemAttributeValue < ApplicationRecord
  include Tenantable
  belongs_to :tenant, optional: true
  # Associations
  belongs_to :item
  belongs_to :item_attribute_definition
  default_scope -> { Current.tenant ? where(tenant_id: Current.tenant.id) : all }
end
