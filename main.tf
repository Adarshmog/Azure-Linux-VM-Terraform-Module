module "resource_group" {
  source      = "./modules/resource_group"
  rg_name     = var.rg_name
  rg_location = var.rg_location
}

module "network" {
  source      = "./modules/network"
  rg_name     = module.resource_group.rg_name
  rg_location = module.resource_group.rg_location

  vnet_name   = var.vnet_name
  subnet_name = var.subnet_name
}

module "nic" {
  source = "./modules/nic"

  rg_name     = module.resource_group.rg_name
  rg_location = module.resource_group.rg_location
  subnet_id   = module.network.subnet_id

  nic_name = var.nic_name
}

module "vm" {
  source = "./modules/vm"

  rg_name     = module.resource_group.rg_name
  rg_location = module.resource_group.rg_location
  nic_id      = module.nic.nic_id

  vm_name        = var.vm_name
  admin_username = var.admin_username
  admin_ssh_key  = var.admin_ssh_key
  vm_size        = var.vm_size
}
