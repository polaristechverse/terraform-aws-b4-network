resource "aws_route_table" "modulePublicRTB" {
  vpc_id = aws_vpc.moduleVPC.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRTB"
  }
  route {
    gateway_id = aws_internet_gateway.moduleIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "modulePublicRTBAssociate" {
  count          = length(var.PublicSubnet_Cidr)
  route_table_id = aws_route_table.modulePublicRTB.id
  subnet_id      = element(aws_subnet.modulePublicSubnets.*.id, count.index)
}

resource "aws_route_table" "modulePrivateRTB" {
  vpc_id = aws_vpc.moduleVPC.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRTB"
  }
}
resource "aws_route" "module_private_route" {
  count                  = var.env == "Prod" ? 1 : 0
  route_table_id         = aws_route_table.modulePrivateRTB.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.NGW
}
resource "aws_route_table_association" "modulePrivateRTBAssociate" {
  count          = length(var.PrivateSubnet_Cidr)
  route_table_id = aws_route_table.modulePrivateRTB.id
  subnet_id      = element(aws_subnet.modulePrivateSubnets.*.id, count.index)
}
