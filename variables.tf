variable "update_resources" {
  description = <<EOT
Map of update_resources, attributes below
Required:
    - type
Optional:
    - body
    - ignore_casing
    - ignore_missing_property
    - ignore_other_items_in_list
    - list_unique_id_property
    - locks
    - name
    - parent_id
    - read_headers
    - read_override
    - read_query_parameters
    - replace_triggers_external_values
    - resource_id
    - response_export_values
    - retry
    - sensitive_body
    - sensitive_body_version
    - update_headers
    - update_query_parameters
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    type                       = string
    body                       = optional(any)
    ignore_casing              = optional(bool)
    ignore_missing_property    = optional(bool)
    ignore_other_items_in_list = optional(list(string))
    list_unique_id_property    = optional(map(string))
    locks                      = optional(list(string))
    name                       = optional(string)
    parent_id                  = optional(string)
    read_headers               = optional(map(string))
    read_override = optional(object({
      action = string
      method = string
    }))
    read_query_parameters            = optional(map(any))
    replace_triggers_external_values = optional(any)
    resource_id                      = optional(string)
    response_export_values           = optional(any)
    retry = optional(object({
      error_message_regex  = list(string)
      interval_seconds     = optional(number)
      max_interval_seconds = optional(number)
      multiplier           = optional(number)
      randomization_factor = optional(number)
    }))
    sensitive_body          = optional(any)
    sensitive_body_version  = optional(map(string))
    update_headers          = optional(map(string))
    update_query_parameters = optional(map(any))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds <= 120))
      )
    ])
    error_message = "must be at most 120"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds <= 300))
      )
    ])
    error_message = "must be at most 300"
  }
  validation {
    condition = alltrue([
      for k, v in var.update_resources : (
        v.read_override == null || (contains(["POST"], v.read_override.method))
      )
    ])
    error_message = "must be one of: \"POST\""
  }
  # Note: 9 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

