module "security_groups" {
  source = "./modules/security_groups"
  vpc_id = var.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  ec2_sg_id = module.security_groups.ec2_sg_id
  key_name  = var.key_name
}

module "rds" {
  source = "./modules/rds"

  rds_sg_id = module.security_groups.rds_sg_id
  db_username = var.db_username
  db_password = var.db_password
  subnet_ids = var.subnet_ids
}
