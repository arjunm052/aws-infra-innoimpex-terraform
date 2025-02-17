module "db" {
  source = "terraform-aws-modules/rds/aws"

  identifier = var.identifier

  engine            = "mysql"
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage

  db_name  = var.db_name
  username = var.username
  manage_master_user_password = var.manage_master_user_password
  port     = var.port

  iam_database_authentication_enabled = var.iam_database_authentication_enabled

  vpc_security_group_ids = [aws_security_group.mysql_sg.id]

  maintenance_window = var.maintenance_window
  backup_window      = var.backup_window

  monitoring_interval    = var.monitoring_interval
  monitoring_role_name   = var.monitoring_role_name
  create_monitoring_role = var.create_monitoring_role

  tags = var.tags

  create_db_subnet_group = var.create_db_subnet_group
  subnet_ids             = data.terraform_remote_state.vpc.outputs.private_subnets

  family                = var.family
  major_engine_version  = var.major_engine_version
  deletion_protection   = var.deletion_protection

  parameters = var.parameters
}
