class Item < ApplicationRecord
  include Tenantable
  belongs_to :tenant, optional: true
  default_scope -> { Current.tenant ? where(tenant_id: Current.tenant.id) : all }
  # Associations
  belongs_to :item_kind
  has_many :item_attribute_values, dependent: :destroy

  validates :item_no, presence: true, uniqueness: { scope: :tenant_id }
end
