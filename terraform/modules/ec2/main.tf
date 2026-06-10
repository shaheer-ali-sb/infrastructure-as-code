resource "aws_instance" "ec2_instance" {

  ami           = "ami-07216ac99dc46a187"
  instance_type = "t3.micro"
  
  key_name = var.key_name

  vpc_security_group_ids = [var.ec2_sg_id]

  tags = {
    Name = "Terraform-EC2"
  }

}
