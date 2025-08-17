variable "cluster_name" {
  type = string
  description = "The name of the EKS cluster, used for naming resources"
  
}

variable "master_arn" {
    type = string
    description = "The ARN of the EKS cluster master role"
  
}


variable "worker_arn" {
    type = string
    description = "The ARN of the EKS cluster worker role"
  
}

variable "public_subnet_ids" {
    type = list(string)
    description = "A list of public subnet IDs for the EKS cluster"
  
}

variable "ssh_key_name" {
    type = string
    description = "The name of the existing SSH key pair to use for EC2 instances"
  
}



