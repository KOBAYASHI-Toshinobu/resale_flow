class ItemCategory < ApplicationRecord
  # Associations
  has_many :item_kinds, dependent: :destroy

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
