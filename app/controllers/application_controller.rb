class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :set_current_tenant
  before_action :require_tenant

  private

  def set_current_tenant
    # binding.pry
    subdomain = request.headers['X-Subdomain']&.presence
    # tenant_id = request.headers['X-Tenant-ID'] || params[:tenant_id]

    if subdomain.present?
      # Resolve tenant by subdomain (e.g., 'acme' -> Tenant.find_by(subdomain: 'acme'))
      Current.tenant = Tenant.find_by(subdomain: subdomain)
    # elsif tenant_id.present?
    #   # Fall back to tenant_id if provided
    #   Current.tenant = Tenant.find_by(id: tenant_id)
    end
  end

  def require_tenant
    return if Current.tenant&.active?

    render plain: "Tenant not found", status: :not_found
  end
end
