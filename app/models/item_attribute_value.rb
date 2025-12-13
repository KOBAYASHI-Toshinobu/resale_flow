class ItemAttributeValue < ApplicationRecord
  # Associations
  belongs_to :item
  belongs_to :item_attribute_definition
end
