# Azure Monitor diagnostic setting

Route selected logs or metrics to Log Analytics, a storage account or Event Hubs. Choose categories supported by the target. Export and ingestion can incur charges.

## Example

Replace the sample IDs with outputs from the resources in your stack.

```hcl
module "diagnostic_setting" {
  source                     = "../../tf-module-azurerm-monitor-diagnostic-setting"
  workload                   = "orders"
  environment                = "dev"
  rule_name                  = "sample"
  target_resource_id         = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.KeyVault/vaults/kv-orders"
  log_analytics_workspace_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.OperationalInsights/workspaces/law-orders"
  log_categories             = ["AuditEvent"]
}
```

Terraform 1.9+ and AzureRM ~> 4.81 are required. Configure the provider in the caller. The module exports `id` and `name`. Use `name_override` for a custom name. Run `cd test && go test -count=1 ./...` for provider-free input checks and mocked plans. Set `TERRATEST_OFFLINE=true` to skip provider checks. No test deploys to Azure.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions and sibling repositories required alongside this checkout.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_monitor_diagnostic_setting.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_diagnostic_setting) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_eventhub_authorization_rule_id"></a> [eventhub\_authorization\_rule\_id](#input\_eventhub\_authorization\_rule\_id) | Event Hub namespace authorization rule. | `string` | `null` | no |
| <a name="input_eventhub_name"></a> [eventhub\_name](#input\_eventhub\_name) | Event Hub destination. | `string` | `null` | no |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_log_analytics_destination_type"></a> [log\_analytics\_destination\_type](#input\_log\_analytics\_destination\_type) | Dedicated for resource-specific tables or AzureDiagnostics for the shared table. | `string` | `null` | no |
| <a name="input_log_analytics_workspace_id"></a> [log\_analytics\_workspace\_id](#input\_log\_analytics\_workspace\_id) | Destination Log Analytics workspace. | `string` | `null` | no |
| <a name="input_log_categories"></a> [log\_categories](#input\_log\_categories) | Explicit resource log categories. | `set(string)` | `[]` | no |
| <a name="input_log_category_groups"></a> [log\_category\_groups](#input\_log\_category\_groups) | Resource log category groups. | `set(string)` | `[]` | no |
| <a name="input_metric_categories"></a> [metric\_categories](#input\_metric\_categories) | Metrics supported for diagnostic export. | `set(string)` | `[]` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name in place of the generated name. | `string` | `null` | no |
| <a name="input_rule_name"></a> [rule\_name](#input\_rule\_name) | Unique rule suffix such as high-cpu. | `string` | n/a | yes |
| <a name="input_storage_account_id"></a> [storage\_account\_id](#input\_storage\_account\_id) | Optional storage archive destination. | `string` | `null` | no |
| <a name="input_target_resource_id"></a> [target\_resource\_id](#input\_target\_resource\_id) | Resource that emits the selected logs and metrics. | `string` | n/a | yes |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (diag-<workload>-<environment>[-region][-instance]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
<!-- END_TF_DOCS -->