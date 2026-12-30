variables {
  workload                   = "orders"
  environment                = "dev"
  rule_name                  = "sample"
  target_resource_id         = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders"
  log_analytics_workspace_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.OperationalInsights/workspaces/law-orders"
  log_categories             = ["AuditEvent"]
}

run "name" {
  command = plan
  assert {
    condition     = local.name == "diag-orders-dev-sample"
    error_message = "Unexpected resource name."
  }
}
run "invalid" {
  command = plan
  variables {
    log_categories = []
  }
  expect_failures = [var.metric_categories]
}
