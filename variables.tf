variable "virtual_desktop_application_group_lookup" {
  description = <<EOT
Map of virtual_desktop_application_group_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_application_group_lookup : (
        (length(trimspace(v.name)) > 0) && (length(v.name) >= 3 && length(v.name) <= 64) && (can(regex("^[a-zA-Z0-9._-]+$", v.name))) && (can(regex("^[a-zA-Z0-9]", v.name))) && (can(regex("\\w$", v.name)))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 3 and 64 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_application_group_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_application_group_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_application_group_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_application_group_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

