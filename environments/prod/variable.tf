variable "resource_groups" {
  description = "Resource groups to create for this environment."
  type = map(object({
    name     = string
    location = string
  }))
}

variable "virtual_networks" {
  description = "Virtual networks to create for this environment."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "subnets" {
  description = "Subnets to create, keyed by an identifier used by virtual_machines.subnet_key."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "virtual_machines" {
  description = "Linux VMs to create. Each subnet_key must match an entry in subnets."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    size                = string
    admin_username      = string
  }))
}

variable "admin_passwords" {
  description = "Administrator passwords keyed to match virtual_machines. Supply through a secure environment variable or secret store."
  type        = map(string)
  sensitive   = true
}
