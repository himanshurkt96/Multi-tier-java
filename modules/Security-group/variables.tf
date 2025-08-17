variable "vpc_id" {
  type = string
  description = "The ID of the VPC where the security group will be created"
}

variable "cluster_name" {
  type = string
  description = "The name of the EKS cluster, used for naming resources"
}