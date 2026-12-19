module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks

  depends_on = [module.resource_groups]
}

module "subnets" {
  source  = "../../modules/azurerm_subnet"
  subnets = var.subnets

  depends_on = [module.virtual_networks]
}

module "virtual_machines" {
  source = "../../modules/azurerm_linku_virtual_machine"

  virtual_machines = {
    for key, vm in var.virtual_machines : key => {
      name                = vm.name
      location            = vm.location
      resource_group_name = vm.resource_group_name
      subnet_id           = module.subnets.subnet_ids[vm.subnet_key]
      size                = vm.size
      admin_username      = vm.admin_username
    }
  }
  admin_passwords = var.admin_passwords

  depends_on = [module.subnets]
}
