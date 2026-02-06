output "vpc_id" {
  value = aws_vpc.moduleVPC.id
}

output "vpc_name" {
  value = var.vpc_name
}

output "env" {
  value = var.env
}

output "PublicSubnet_Id" {
  value = aws_subnet.modulePublicSubnets.*.id
}

output "PublicSubnet_Id_1" {
  value = aws_subnet.modulePublicSubnets.0.id
}

output "PrivateSubnet_Id" {
  value = aws_subnet.modulePrivateSubnets.*.id
}