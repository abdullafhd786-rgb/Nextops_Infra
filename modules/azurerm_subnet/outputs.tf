output "subnet_ids" {
  description = "Subnet IDs keyed by subnet identifier."
  value = {
    for key, subnet in azurerm_subnet.subnets : key => subnet.id
  }
}
