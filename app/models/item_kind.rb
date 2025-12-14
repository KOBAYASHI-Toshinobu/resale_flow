class ItemKind < ApplicationRecord
  # Associations
  belongs_to :item_category
  has_one :item_attribute_definition, dependent: :destroy
  has_many :items, dependent: :destroy

  # Callbacks
  after_create :create_item_attribute_definition

  # Scopes
  scope :active, -> { where(deleted_at: nil) }

  # Validations
  validates :name, presence: true, uniqueness: true, length: { maximum: 20 }
  validates :order_num, presence: true, numericality: { only_integer: true }

  # Soft delete
  def soft_delete
    update(deleted_at: Time.current)
  end
end
