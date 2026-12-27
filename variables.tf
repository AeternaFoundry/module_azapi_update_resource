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
}

