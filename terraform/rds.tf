resource "aws_db_subnet_group" "db_subnet_group" {
  count      = var.enable_rds ? 1 : 0
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = [aws_subnet.public_subnet_1.id]
}

resource "aws_db_instance" "mysql" {
  count                 = var.enable_rds ? 1 : 0
  allocated_storage     = 20
  engine                = "mysql"
  instance_class        = "db.t3.micro"
  username              = var.db_username
  password              = var.db_password
  skip_final_snapshot   = true
  db_subnet_group_name  = aws_db_subnet_group.db_subnet_group[0].name
  vpc_security_group_ids = [aws_security_group.app_sg.id]
}
