class ItemAttributeDefinition < ApplicationRecord
  include Tenantable
  belongs_to :tenant, optional: true
  default_scope -> { Current.tenant ? where(tenant_id: Current.tenant.id) : all }
  # Associations
  belongs_to :item_kind
  # one-to-one with ItemKind: attributes stored in `properties` JSONB

  # Scopes
  scope :active, -> { where(deleted_at: nil) }

  # Validations
  validates :item_kind_id, uniqueness: true

  VALID_PROPERTY_TYPES = %w[string select integer multiple boolean].freeze

  validate :validate_properties_format

  private

  def validate_properties_format
    return if properties.blank?

    unless properties.is_a?(Array)
      errors.add(:properties, 'must be an array')
      return
    end

    properties.each_with_index do |prop, idx|
      unless prop.is_a?(Hash)
        errors.add(:properties, "item ", idx: idx)
        errors.add(:properties, 'each item must be a hash')
        next
      end

      name = prop['name'] || prop[:name]
      type = (prop['type'] || prop[:type]).to_s

      if name.blank? || !name.is_a?(String)
        errors.add(:properties, "item #{idx} missing or invalid name")
      end

      unless VALID_PROPERTY_TYPES.include?(type)
        errors.add(:properties, "item #{idx} invalid type")
      end

      if type == 'select'
        opts = prop['options'] || prop[:options]
        unless opts.is_a?(Array) && opts.all? { |o| o.is_a?(String) }
          errors.add(:properties, "item #{idx} select type requires options array of strings")
        end
      end
    end
  end
end
