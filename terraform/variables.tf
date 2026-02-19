variable "aws_region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "recuperacion"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "enable_alb" {
  default = true
}

variable "enable_asg" {
  default = true
}

variable "enable_rds" {
  default = false
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  default = "password123"
}

variable "key_name" {
  default = "recuperacion-key"
}