module "vpc" {
  source   = "../../modules/vpc"
  name     = "${var.project}-dev"
  vpc_cidr = "10.0.0.0/16"
  azs      = ["${var.region}a", "${var.region}b"]
}

module "eks" {
  source             = "../../modules/eks"
  name               = "${var.project}-dev"
  kubernetes_version = "1.36"
  subnet_ids         = module.vpc.private_subnet_ids
  depends_on         = [module.vpc]
}
