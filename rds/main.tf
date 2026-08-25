terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.27"
    }
  }

  required_version = ">= 0.14.9"
}

provider "aws" {
  profile = "default"
  region  = "ap-south-1"
}

resource "aws_db_instance" "free_rds" {
  allocated_storage    = 20                # Free tier allows up to 20 GB
  storage_type         = "gp2"
  engine               = "mysql"           # Can be "postgres", "mariadb", etc.
  engine_version       = "8.0"             # Adjust based on engine
  instance_class       = "db.t3.micro"     # Free tier eligible
  name                 = "mydb"
  username             = "admin"
  password             = "YourPassword123!" # Replace with a secure password
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true              # Avoid snapshot charges
  publicly_accessible  = true              # Optional, set false for private
}
