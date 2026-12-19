output "vm_public_ip_addresses" {
  description = "Public IP addresses for the prod virtual machines."
  value       = module.virtual_machines.public_ip_addresses
}

output "azure_subscription_id" {
  description = "Subscription selected for the active Azure authentication context."
  value       = data.azurerm_client_config.current.subscription_id
}
