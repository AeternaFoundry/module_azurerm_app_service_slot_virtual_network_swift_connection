variable "app_service_slot_virtual_network_swift_connections" {
  description = <<EOT
Map of app_service_slot_virtual_network_swift_connections, attributes below
Required:
    - app_service_id
    - slot_name
    - subnet_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    app_service_id = string
    slot_name      = string
    subnet_id      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_virtual_network_swift_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.app_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_virtual_network_swift_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_virtual_network_swift_connections : (
        can(regex("^[0-9a-zA-Z-]{1,60}$", v.slot_name))
      )
    ])
    error_message = "[from validate.AppServiceName: must match ^[0-9a-zA-Z-]{1,60}$]"
  }
}

