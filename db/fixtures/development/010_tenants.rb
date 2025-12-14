Tenant.seed(:subdomain,
  {
    name: "Default Tenant",
    subdomain: "demo1",
    external_id: "tenant_001"
  },
  {
    name: "Second Tenant",
    subdomain: "demo2",
    external_id: "tenant_002"
  }
)
