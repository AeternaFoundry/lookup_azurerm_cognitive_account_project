variable "cognitive_account_project_lookup" {
  description = <<EOT
Map of cognitive_account_project_lookup, attributes below
Required:
    - cognitive_account_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    cognitive_account_name = string
    name                   = string
    resource_group_name    = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]{1,63}$", v.name))
      )
    ])
    error_message = "The Cognitive Services Account Project Name must be between 2 and 64 characters long, start with an alphanumeric character, and contain only alphanumeric characters, dashes(-), periods(.) or underscores(_)."
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        can(regex("^([a-zA-Z0-9]{1}[a-zA-Z0-9_.-]{1,})$", v.cognitive_account_name))
      )
    ])
    error_message = "The Cognitive Services Account Name can only start with an alphanumeric character, and must only contain alphanumeric characters, periods, dashes or underscores."
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_project_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

