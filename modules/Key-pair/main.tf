data "aws_key_pair" "demo_key" {
  key_name = var.ssh_key_name
  
}