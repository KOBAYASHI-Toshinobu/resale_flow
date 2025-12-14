module Tenantable
  extend ActiveSupport::Concern

  included do
    before_validation :assign_current_tenant
    validates :tenant, presence: true, on: :create
  end

  private

  def assign_current_tenant
    return if self.tenant.present?
    return unless defined?(Current) && Current.respond_to?(:tenant)

    self.tenant = Current.tenant if Current.tenant
  end
end
