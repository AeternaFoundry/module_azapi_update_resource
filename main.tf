resource "azapi_update_resource" "update_resources" {
  for_each = var.update_resources

  type                             = each.value.type
  body                             = each.value.body
  ignore_casing                    = each.value.ignore_casing
  ignore_missing_property          = each.value.ignore_missing_property
  ignore_other_items_in_list       = each.value.ignore_other_items_in_list
  list_unique_id_property          = each.value.list_unique_id_property
  locks                            = each.value.locks
  name                             = each.value.name
  parent_id                        = each.value.parent_id
  read_headers                     = each.value.read_headers
  read_override                    = each.value.read_override
  read_query_parameters            = each.value.read_query_parameters
  replace_triggers_external_values = each.value.replace_triggers_external_values
  resource_id                      = each.value.resource_id
  response_export_values           = each.value.response_export_values
  retry                            = each.value.retry
  sensitive_body                   = each.value.sensitive_body
  sensitive_body_version           = each.value.sensitive_body_version
  update_headers                   = each.value.update_headers
  update_query_parameters          = each.value.update_query_parameters

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

