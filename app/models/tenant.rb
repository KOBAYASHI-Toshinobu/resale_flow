class Tenant < ApplicationRecord
  # Associations
  has_many :item_categories, dependent: :restrict_with_exception
  has_many :item_kinds, through: :item_categories
  has_many :items, dependent: :restrict_with_exception
  has_many :item_attribute_definitions, dependent: :restrict_with_exception
  has_many :item_attribute_values, dependent: :restrict_with_exception

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :subdomain, presence: true, uniqueness: true
  validates :external_id, presence: true, uniqueness: true

  scope :active, -> { where(deleted_at: nil) }

  def active?
    deleted_at.nil?
  end

  def soft_delete
    update(deleted_at: Time.current)
  end
end
