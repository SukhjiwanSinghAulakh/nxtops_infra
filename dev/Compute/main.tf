module "nic" {
  source = "../../../modules/nic"
  nic    = var.nic
}

module "vm" {

  source = "../../../modules/vm"
  vm     = var.vm
}