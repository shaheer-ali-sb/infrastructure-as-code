resource "aws_db_subnet_group" "rds_subnet" {

  name       = "terraform-rds-subnet-group"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "Terraform-RDS-SubnetGroup"
  }

}

resource "aws_db_instance" "rds_instance" {

  identifier        = "terraform-rds-db"
  engine            = "mysql"
  engine_version    = "8.0"

  instance_class    = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp2"

  db_name  = "appdb"

  username = var.db_username
  password = var.db_password

  publicly_accessible = false

  vpc_security_group_ids = [var.rds_sg_id]

  db_subnet_group_name = aws_db_subnet_group.rds_subnet.name

  skip_final_snapshot = true

  tags = {
    Name = "Terraform-RDS"
  }

}
