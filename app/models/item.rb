class Item < ApplicationRecord
  # Associations
  belongs_to :item_kind
  has_many :item_attribute_values, dependent: :destroy
end
