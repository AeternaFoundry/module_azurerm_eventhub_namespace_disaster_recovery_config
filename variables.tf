variable "eventhub_namespace_disaster_recovery_configs" {
  description = <<EOT
Map of eventhub_namespace_disaster_recovery_configs, attributes below
Required:
    - name
    - namespace_name
    - partner_namespace_id
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                 = string
    namespace_name       = string
    partner_namespace_id = string
    resource_group_name  = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,58}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The authorization rule name can contain only letters, numbers, periods, hyphens and underscores. The name must start and end with a letter or number and be up to 60 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        can(regex("^[a-zA-Z][-a-zA-Z0-9]{4,48}[a-zA-Z0-9]$", v.namespace_name))
      )
    ])
    error_message = "The namespace name can contain only letters, numbers and hyphens. The namespace must start with a letter, and it must end with a letter or number and be between 6 and 50 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventhub_namespace_disaster_recovery_configs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.partner_namespace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

