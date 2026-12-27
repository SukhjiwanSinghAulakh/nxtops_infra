module "vnet" {
  source = "../../../modules/vnet"
  vnet   = var.vnet
}

module "subnet" {
  source = "../../../modules/subnet"
  subnet = var.subnet
}

module "pip" {
  source    = "../../../modules/pip"
  public_ip = var.public_ip
}