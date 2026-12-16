variable "network_manager_ipam_pools" {
  description = <<EOT
Map of network_manager_ipam_pools, attributes below
Required:
    - address_prefixes
    - location
    - name
    - network_manager_id
Optional:
    - description
    - display_name
    - parent_pool_name
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    address_prefixes   = list(string)
    location           = string
    name               = string
    network_manager_id = string
    description        = optional(string)
    display_name       = optional(string)
    parent_pool_name   = optional(string)
    tags               = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.name))
      )
    ])
    error_message = "`name` must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        v.display_name == null || (can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.display_name)))
      )
    ])
    error_message = "`display_name` must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        v.parent_pool_name == null || (can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.parent_pool_name)))
      )
    ])
    error_message = "`parent_pool_name` must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_ipam_pools : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

