output "update_resources_id" {
  description = "Map of id values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.id }
}
output "update_resources_body" {
  description = "Map of body values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.body }
}
output "update_resources_ignore_casing" {
  description = "Map of ignore_casing values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.ignore_casing }
}
output "update_resources_ignore_missing_property" {
  description = "Map of ignore_missing_property values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.ignore_missing_property }
}
output "update_resources_ignore_other_items_in_list" {
  description = "Map of ignore_other_items_in_list values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.ignore_other_items_in_list }
}
output "update_resources_list_unique_id_property" {
  description = "Map of list_unique_id_property values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.list_unique_id_property }
}
output "update_resources_locks" {
  description = "Map of locks values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.locks }
}
output "update_resources_name" {
  description = "Map of name values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.name }
}
output "update_resources_output" {
  description = "Map of output values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.output }
}
output "update_resources_parent_id" {
  description = "Map of parent_id values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.parent_id }
}
output "update_resources_read_headers" {
  description = "Map of read_headers values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.read_headers }
}
output "update_resources_read_override" {
  description = "Map of read_override values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.read_override }
}
output "update_resources_read_query_parameters" {
  description = "Map of read_query_parameters values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.read_query_parameters }
}
output "update_resources_replace_triggers_external_values" {
  description = "Map of replace_triggers_external_values values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.replace_triggers_external_values }
}
output "update_resources_resource_id" {
  description = "Map of resource_id values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.resource_id }
}
output "update_resources_response_export_values" {
  description = "Map of response_export_values values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.response_export_values }
}
output "update_resources_retry" {
  description = "Map of retry values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.retry }
}
output "update_resources_sensitive_body_version" {
  description = "Map of sensitive_body_version values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.sensitive_body_version }
}
output "update_resources_type" {
  description = "Map of type values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.type }
}
output "update_resources_update_headers" {
  description = "Map of update_headers values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.update_headers }
}
output "update_resources_update_query_parameters" {
  description = "Map of update_query_parameters values across all update_resources, keyed the same as var.update_resources"
  value       = { for k, v in azapi_update_resource.update_resources : k => v.update_query_parameters }
}

