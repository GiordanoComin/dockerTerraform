output "subnet_id" {
  description = "id da subnet"
  value = aws_subnet.subnet.id
}

output "security_group_id" {
    description = "id do security group"
    value = aws_security_group.security_group.id
}