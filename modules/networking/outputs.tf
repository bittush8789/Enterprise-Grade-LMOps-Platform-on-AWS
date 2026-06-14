output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}

output "private_subnets" {
  value       = aws_subnet.private[*].id
  description = "List of IDs of private subnets"
}

output "public_subnets" {
  value       = aws_subnet.public[*].id
  description = "List of IDs of public subnets"
}

output "vpc_cidr_block" {
  value       = aws_vpc.main.cidr_block
  description = "The CIDR block of the VPC"
}
