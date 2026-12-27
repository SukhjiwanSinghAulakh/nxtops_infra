module "nsg" {
  source = "../../../modules/nsg"
  nsg    = var.nsg
}

module "subnet_nsg_association" {
  depends_on = [module.nsg] 
  source = "../../../modules/nsg_association"
  subnet_nsg_association = var.subnet_nsg_association
}