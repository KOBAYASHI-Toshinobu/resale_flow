class ItemKind < ApplicationRecord
  include Tenantable
  belongs_to :tenant, optional: true
  default_scope -> { Current.tenant ? where(tenant_id: Current.tenant.id) : all }
  # Associations
  belongs_to :item_category
  has_one :item_attribute_definition, dependent: :destroy
  has_many :items, dependent: :destroy

  # Callbacks
  after_create :create_item_attribute_definition

  # Scopes
  scope :active, -> { where(deleted_at: nil) }

  # Validations
  validates :name, presence: true, uniqueness: { scope: :tenant_id }, length: { maximum: 20 }
  validates :order_num, presence: true, numericality: { only_integer: true }

  # Soft delete
  def soft_delete
    update(deleted_at: Time.current)
  end

  # Overrides
  def create_item_attribute_definition
    return if item_attribute_definition.present? && item_attribute_definition.persisted?

    definition = build_item_attribute_definition(tenant: tenant)
    definition.save!
  end
end
