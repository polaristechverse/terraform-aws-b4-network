resource "aws_subnet" "modulePublicSubnets" {
  vpc_id                  = aws_vpc.moduleVPC.id
  count                   = length(var.PublicSubnet_Cidr)
  cidr_block              = element(var.PublicSubnet_Cidr, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }
}

resource "aws_subnet" "modulePrivateSubnets" {
  vpc_id                  = aws_vpc.moduleVPC.id
  count                   = length(var.PrivateSubnet_Cidr)
  cidr_block              = element(var.PrivateSubnet_Cidr, count.index)
  availability_zone       = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-PrivateSubnet-${count.index + 1}"
  }
}