resource "aws_db_subnet_group" "prod-db-subnet-group" {
  name = "prod-db-subnet-group"
  subnet_ids = [
    aws_subnet.subnet1-public.id,
    aws_subnet.subnet2-public.id,
    aws_subnet.subnet3-public.id
  ]
  tags = {
    Name = "production-db-subnet-group"
  }
}


resource "aws_db_instance" "prod-db-instance" {
  identifier           = "prod-db"
  allocated_storage    = 20
  storage_type         = "gp2"
  db_name              = "mydb"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.medium"
  username             = "adminuser"
  password             = aws_secretsmanager_secret_version.db_secret_version.secret_string
  publicly_accessible  = true
  parameter_group_name = "default.mysql8.0"
  db_subnet_group_name = aws_db_subnet_group.prod-db-subnet-group.id
  depends_on           = [aws_secretsmanager_secret.db_secret]
  skip_final_snapshot    = true  # Disables the slow final backup
  deletion_protection    = false # Allows Terraform to actually delete it
}