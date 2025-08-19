module "networking" {
  source               = "./modules/networking"
  project              = var.project
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "presentation" {
  source         = "./modules/presentation"
  project        = var.project
  vpc_id         = module.networking.vpc_id
  public_subnets = module.networking.public_subnets
}

module "logic" {
  source          = "./modules/logic"
  project         = var.project
  vpc_id   = module.networking.vpc_id
  private_subnets = module.networking.private_subnets
  ami_id          = var.ami_id
  alb_sg_id       = module.presentation.alb_sg_id
  target_group_arn = module.presentation.target_group_arn
}

module "data" {
  source          = "./modules/data"
  project         = var.project
  vpc_id      = module.networking.vpc_id
  private_subnets = module.networking.private_subnets
  app_sg_id       = module.logic.app_sg_id
  db_username     = var.db_username
  db_password     = var.db_password
}