variable "stack_hci_virtual_hard_disks" {
  description = <<EOT
Map of stack_hci_virtual_hard_disks, attributes below
Required:
    - custom_location_id
    - disk_size_in_gb
    - location
    - name
    - resource_group_name
Optional:
    - block_size_in_bytes
    - disk_file_format
    - dynamic_enabled
    - hyperv_generation
    - logical_sector_in_bytes
    - physical_sector_in_bytes
    - storage_path_id
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    custom_location_id       = string
    disk_size_in_gb          = number
    location                 = string
    name                     = string
    resource_group_name      = string
    block_size_in_bytes      = optional(number)
    disk_file_format         = optional(string)
    dynamic_enabled          = optional(bool)
    hyperv_generation        = optional(string)
    logical_sector_in_bytes  = optional(number)
    physical_sector_in_bytes = optional(number)
    storage_path_id          = optional(string)
    tags                     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        can(regex("^[a-zA-Z0-9][\\-\\.\\_a-zA-Z0-9]{0,62}[a-zA-Z0-9]$", v.name))
      )
    ])
    error_message = "name must begin and end with an alphanumeric character, be between 2 and 64 characters in length and can only contain alphanumeric characters, hyphens, periods or underscores."
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.disk_size_in_gb >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.block_size_in_bytes == null || (v.block_size_in_bytes >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.disk_file_format == null || (contains(["vhd", "vhdx"], v.disk_file_format))
      )
    ])
    error_message = "must be one of: vhd, vhdx"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.hyperv_generation == null || (contains(["V1", "V2"], v.hyperv_generation))
      )
    ])
    error_message = "must be one of: V1, V2"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.logical_sector_in_bytes == null || (v.logical_sector_in_bytes >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.physical_sector_in_bytes == null || (v.physical_sector_in_bytes >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_virtual_hard_disks : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 8 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

