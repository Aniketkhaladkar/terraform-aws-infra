module "s3" {
  source = "./modules/s3"
  project_name = var.project_name
  region = var.aws_region
}

module "ec2" {
  source = "./modules/ec2"
  project_name = var.project_name
  ssh_allowed_cidr = var.ssh_allowed_cidr
  region = var.aws_region
  ssh_public_key = file("~/.ssh/id_rsa.pub")
}

module "rds" {
  source = "./modules/rds"
  project_name = var.project_name
  region = var.aws_region
}
