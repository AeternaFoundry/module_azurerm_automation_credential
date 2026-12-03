variable "automation_credentials" {
  description = <<EOT
Map of automation_credentials, attributes below
Required:
    - automation_account_name
    - name
    - password
    - password_key_vault_id (optional, alternative to password)
    - password_key_vault_secret_name (optional, alternative to password)
    - resource_group_name
    - username
Optional:
    - description
EOT

  type = map(object({
    automation_account_name        = string
    name                           = string
    password                       = string
    password_key_vault_id          = optional(string)
    password_key_vault_secret_name = optional(string)
    resource_group_name            = string
    username                       = string
    description                    = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_credentials : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_credentials : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_credentials : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_credentials : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_credentials : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{4,48}[0-9a-zA-Z]$", v.automation_account_name))
      )
    ])
    error_message = "The account name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The account name length must be from 6 to 50 characters."
  }
}

