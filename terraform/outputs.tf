output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "IDs of the subnets, by name"
  value       = { for k, v in aws_subnet.this : k => v.id }
}

output "security_group_ids" {
  description = "IDs for the security groups, by name"
  value = {
    wazuh    = aws_security_group.wazuh.id
    web      = aws_security_group.web.id
    db       = aws_security_group.db.id
    attacker = aws_security_group.attacker.id
  }
}