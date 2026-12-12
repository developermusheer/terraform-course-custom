resource "aws_db_subnet_group" "db" {
  name       = "${var.project}-db-subnets"
  subnet_ids = data.aws_subnets.default.ids
}

resource "aws_security_group" "db" {
  name        = "${var.project}-rds-sg"
  description = "MySQL access from inside the VPC only"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [data.aws_vpc.default.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "mysql" {
  identifier        = "${var.project}-mysql"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  allocated_storage = 20
  storage_type      = "gp3"
  db_name           = "appdb"
  username          = var.db_username

  # AWS generates the password and stores it in Secrets Manager (no password in code)
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.db.id]
  publicly_accessible    = false
  multi_az               = false

  backup_retention_period = 0    # demo only: no automated backups
  skip_final_snapshot     = true # demo only: destroy without a final snapshot
  deletion_protection     = false
  apply_immediately       = true
}

# Notify the SNS topic about DB failures, low storage, etc.
resource "aws_db_event_subscription" "mysql" {
  name        = "${var.project}-rds-events"
  sns_topic   = aws_sns_topic.alerts.arn
  source_type = "db-instance"
  source_ids  = [aws_db_instance.mysql.identifier]
  event_categories = [
    "availability",
    "failure",
    "low storage",
  ]
}
