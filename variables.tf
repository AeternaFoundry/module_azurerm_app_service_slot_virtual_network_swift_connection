variable "app_service_slot_virtual_network_swift_connections" {
  description = <<EOT
Map of app_service_slot_virtual_network_swift_connections, attributes below
Required:
    - app_service_id
    - slot_name
    - subnet_id
EOT

  type = map(object({
    app_service_id = string
    slot_name      = string
    subnet_id      = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_virtual_network_swift_connections : (
        can(regex("^[0-9a-zA-Z-]{1,60}$", v.slot_name))
      )
    ])
    error_message = "[from validate.AppServiceName: must match ^[0-9a-zA-Z-]{1,60}$]"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

