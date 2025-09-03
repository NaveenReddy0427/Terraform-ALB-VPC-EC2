provider "aws" {
  region = var.region
}

# VPC
module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.vpc_cidr
  project    = var.project
}

# Subnets
module "subnet_a" {
  source             = "./modules/subnet"
  vpc_id             = module.vpc.vpc_id
  cidr_block         = var.subnet_a_cidr
  availability_zone  = var.az_a
  igw_id             = module.vpc.igw_id
  project            = var.project
}

module "subnet_b" {
  source             = "./modules/subnet"
  vpc_id             = module.vpc.vpc_id
  cidr_block         = var.subnet_b_cidr
  availability_zone  = var.az_b
  igw_id             = module.vpc.igw_id
  project            = var.project
}

# EC2 (in Subnet A)
module "ec2" {
  source     = "./modules/ec2"
  subnet_id  = module.subnet_a.subnet_id
  sg_id      = module.vpc.sg_id
  project    = var.project
}

# ALB across 2 subnets
module "alb" {
  source     = "./modules/alb"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = [module.subnet_a.subnet_id, module.subnet_b.subnet_id]
  sg_id      = module.vpc.sg_id
  ec2_id     = module.ec2.ec2_id
  project    = var.project
}


