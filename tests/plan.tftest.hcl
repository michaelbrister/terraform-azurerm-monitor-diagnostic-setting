mock_provider "azurerm" {}
variables {
  workload                   = "orders"
  environment                = "dev"
  rule_name                  = "sample"
  target_resource_id         = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders"
  log_analytics_workspace_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.OperationalInsights/workspaces/law-orders"
  log_categories             = ["AuditEvent"]
}

run "configuration" {
  command = plan
  assert {
    condition     = one(azurerm_monitor_diagnostic_setting.this.enabled_log).category == "AuditEvent" && azurerm_monitor_diagnostic_setting.this.log_analytics_workspace_id == var.log_analytics_workspace_id
    error_message = "Incorrect diagnostic-setting configuration."
  }
}
