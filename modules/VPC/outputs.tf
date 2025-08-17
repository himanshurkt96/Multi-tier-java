output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.eks_vpc.id
  
}

output "subnet_ids" {
  description = "The IDs of the subnets"
  value       = aws_subnet.eks_subnet[*].id
  
}

output "internet_gateway" {
    description = "The ID of the Internet Gateway"
    value       = aws_internet_gateway.eks_igw.id
}