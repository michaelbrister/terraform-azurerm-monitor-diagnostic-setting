resource "azurerm_monitor_diagnostic_setting" "this" {
  name                           = local.name
  target_resource_id             = var.target_resource_id
  log_analytics_workspace_id     = var.log_analytics_workspace_id
  log_analytics_destination_type = var.log_analytics_destination_type
  storage_account_id             = var.storage_account_id
  eventhub_authorization_rule_id = var.eventhub_authorization_rule_id
  eventhub_name                  = var.eventhub_name

  lifecycle {
    precondition {
      condition     = anytrue([for id in [var.log_analytics_workspace_id, var.storage_account_id, var.eventhub_authorization_rule_id] : try(trimspace(id) != "", false)])
      error_message = "At least one diagnostic destination is required."
    }
  }
  dynamic "enabled_log" {
    for_each = var.log_categories
    content { category = enabled_log.value }
  }
  dynamic "enabled_log" {
    for_each = var.log_category_groups
    content { category_group = enabled_log.value }
  }
  dynamic "enabled_metric" {
    for_each = var.metric_categories
    content { category = enabled_metric.value }
  }
}
