output "public_ip_addresses" {
  description = "Public IP addresses keyed by virtual machine identifier."
  value = {
    for key, public_ip in azurerm_public_ip.vm : key => public_ip.ip_address
  }
}

output "network_interface_ids" {
  description = "Network interface IDs keyed by virtual machine identifier."
  value = {
    for key, network_interface in azurerm_network_interface.vm : key => network_interface.id
  }
}
