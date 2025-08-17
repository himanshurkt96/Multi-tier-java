variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  
}

variable "cluster_name" {
  description = "The name tag for the VPC"
  type        = string
  
}

variable "subnet_cidr_blocks" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
  
}


