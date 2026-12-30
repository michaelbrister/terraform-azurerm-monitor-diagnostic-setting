variable "workload" {
  description = "Short workload or application name used in CAF naming (diag-<workload>-<environment>[-region][-instance])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}


variable "name_override" {
  description = "Explicit resource name in place of the generated name."
  type        = string
  default     = null
  validation {
    condition     = var.name_override == null ? true : trimspace(var.name_override) != ""
    error_message = "name_override cannot be blank."
  }
}

variable "rule_name" {
  description = "Unique rule suffix such as high-cpu."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.rule_name))
    error_message = "Use alphanumeric words separated by single hyphens."
  }
}


variable "target_resource_id" {
  description = "Resource that emits the selected logs and metrics."
  type        = string
  nullable    = false
}

variable "log_analytics_workspace_id" {
  description = "Destination Log Analytics workspace."
  type        = string
  default     = null
}

variable "storage_account_id" {
  description = "Optional storage archive destination."
  type        = string
  default     = null
}

variable "eventhub_authorization_rule_id" {
  description = "Event Hub namespace authorization rule."
  type        = string
  default     = null
}

variable "eventhub_name" {
  description = "Event Hub destination."
  type        = string
  default     = null
  validation {
    condition     = var.eventhub_name == null || var.eventhub_authorization_rule_id != null
    error_message = "Event Hub delivery requires an authorization rule."
  }
}

variable "log_analytics_destination_type" {
  description = "Dedicated for resource-specific tables or AzureDiagnostics for the shared table."
  type        = string
  default     = null
  validation {
    condition     = var.log_analytics_destination_type == null ? true : var.log_analytics_workspace_id != null && contains(["Dedicated", "AzureDiagnostics"], var.log_analytics_destination_type)
    error_message = "Specify a workspace and a supported destination type."
  }
}

variable "log_categories" {
  description = "Explicit resource log categories."
  type        = set(string)
  default     = []
  nullable    = false
}

variable "log_category_groups" {
  description = "Resource log category groups."
  type        = set(string)
  default     = []
  nullable    = false
  validation {
    condition     = length(var.log_category_groups) == 0 || length(var.log_categories) == 0
    error_message = "Choose categories or category groups, not both."
  }
}

variable "metric_categories" {
  description = "Metrics supported for diagnostic export."
  type        = set(string)
  default     = []
  nullable    = false
  validation {
    condition     = length(var.metric_categories) + length(var.log_categories) + length(var.log_category_groups) > 0
    error_message = "Select a log category, category group or metric."
  }
}
