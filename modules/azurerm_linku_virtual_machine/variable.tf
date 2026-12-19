variable "virtual_machines" {
  description = "Linux VM configurations keyed by a stable identifier."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_id           = string
    size                = string
    admin_username      = string
  }))
}

variable "admin_passwords" {
  description = "Administrator passwords keyed to match virtual_machines. Supply securely, not in source control."
  type        = map(string)
  sensitive   = true
}