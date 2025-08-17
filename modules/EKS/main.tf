resource "aws_eks_cluster" "eks_cluster" {
    name=var.cluster_name
    role_arn = var.master_arn

    vpc_config {
      subnet_ids = [ var.public_subnet_ids[0], var.public_subnet_ids[1] ]
    }

     tags = {
       Name = var.cluster_name
     }  
}

data "aws_availability_zone" "availability_zone" {}
  
data "aws_ami" "ubuntu_ami" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
 
}

resource "aws_instance" "kubectl_server" {
    ami = data.aws_ami.ubuntu_ami.id
    instance_type = "t2.micro"
    key_name = var.ssh_key_name
    subnet_id = var.public_subnet_id
    associate_public_ip_address = true
    vpc_security_group_ids = [var.eks_security_group_id]

    tags = {
      Name = "${var.cluster_name}-kubectl-server"
    }
  
}


resource "aws_eks_node_group" "eks_node_group" {
    cluster_name = var.cluster_name
    node_group_name = "Worker-nodes"
    node_role_arn = var.worker_arn
    subnet_ids = [ var.public_subnet_id, var.public_subnet_id ]
    capacity_type = "ON_DEMAND"
    instance_types = ["t2.medium"]

    remote_access {
      ec2_ssh_key = var.ssh_key_name
      source_security_group_ids = [var.eks_security_group_id]

    }

    labels = {
      Environment = "Production"
        Team        = "DevOps"
    }

    scaling_config {
        desired_size = var.woeker_desired_size
        max_size     = var.woeker_desired_size
        min_size     = var.worker_desired_size

    }

    update_config {
        max_unavailable = 1
    }
}