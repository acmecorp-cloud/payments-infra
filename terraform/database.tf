resource "aws_db_instance" "payments_db" {
  identifier             = "payments-db"
  engine                 = "postgres"
  engine_version         = "16.3"
  instance_class         = "db.t3.medium"
  allocated_storage      = 50
  username               = "payments_admin"
  manage_master_user_password = true
  publicly_accessible    = true
  storage_encrypted      = false
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.payments_db.id]
}
