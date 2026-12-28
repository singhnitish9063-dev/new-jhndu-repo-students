module "resource_groups" {
  
  source = "../../modules/azurerm_resource_group"
  rgs = var.resource_groups
  
}

module "virtual_network" {
  
  source = "../../modules/azurerm_virtual_network"
  depends_on = [ module.resource_groups ]
  vnets = var.virtual_network
}

module "subnets" {
  
  source = "../../modules/azurerm_subnet"
  depends_on = [ module.virtual_network ]
  snets = var.subnets
}