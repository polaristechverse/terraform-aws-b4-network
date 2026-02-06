resource "aws_vpc" "moduleVPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
    Env    = var.env
  }
}

resource "aws_internet_gateway" "moduleIGW" {
  vpc_id = aws_vpc.moduleVPC.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}
