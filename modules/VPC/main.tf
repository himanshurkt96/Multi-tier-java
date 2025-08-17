resource "aws_vpc" "eks_vpc" {
  cidr_block = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.cluster_name
  }
  
}


resource "aws_internet_gateway" "eks_igw" {
  vpc_id = aws_vpc.eks_vpc.id

  tags = {
    Name = "${var.cluster_name}-igw"
  }
  
}

resource "aws_route_table" "eks_rt" {
  vpc_id = aws_vpc.eks_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eks_igw.id
  
}
    tags = {
        Name = "${var.cluster_name}-rt"
    }
}

data "aws_availability_zones" "available" {}

resource "aws_subnet" "eks_subnet" {
  vpc_id            = aws_vpc.eks_vpc.id
  count             = length(var.subnet_cidr_blocks)
  cidr_block= var.subnet_cidr_blocks[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
   map_public_ip_on_launch = true

   tags = {
     Name = "${var.cluster_name}-subnet-${count.index}"
   }
}

resource "aws_route_table_association" "eks_rta" {
  count          = length(var.subnet_cidr_blocks)
  subnet_id      = aws_subnet.eks_subnet[count.index].id
  route_table_id = aws_route_table.eks_rt.id
  

}