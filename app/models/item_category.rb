class ItemCategory < ApplicationRecord
  include Tenantable
  belongs_to :tenant, optional: true
  default_scope -> { Current.tenant ? where(tenant_id: Current.tenant.id) : all }
  # Associations
  has_many :item_kinds, dependent: :destroy

  # Scopes
  scope :active, -> { where(deleted_at: nil) }

  # Validations
  validates :name, presence: true, uniqueness: { scope: :tenant_id }, length: { maximum: 20 }
  validates :order_num, presence: true, numericality: { only_integer: true }

  # Soft delete
  def soft_delete
    update(deleted_at: Time.current)
  end
end
