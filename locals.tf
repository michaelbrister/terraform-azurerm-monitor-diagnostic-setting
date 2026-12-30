locals {
  generated_name = lower(join("-", compact(["diag", var.workload, var.environment, var.location_short, var.instance, var.rule_name])))
  name           = coalesce(var.name_override, local.generated_name)

}
