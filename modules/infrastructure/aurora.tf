# Cluster de Aurora
resource "aws_rds_cluster" "aurora" {
  cluster_identifier      = "${var.project_name}-aurora-cluster"
  engine                 = "aurora-mysql"
  engine_mode            = "provisioned"
  engine_version         = "8.0.mysql_aurora.3.04.0"
  database_name          = var.db_name
  master_username        = jsondecode(aws_secretsmanager_secret_version.aurora_credentials.secret_string)["username"]
  master_password        = jsondecode(aws_secretsmanager_secret_version.aurora_credentials.secret_string)["password"]
  skip_final_snapshot    = var.environment == "Produccion" ? false : true
  vpc_security_group_ids = [aws_security_group.aurora_sg.id]
  db_subnet_group_name   = aws_db_subnet_group.aurora.name
  backup_retention_period = var.aurora_backup_retention_period
  preferred_backup_window = "07:00-09:00"
  storage_encrypted      = true

  tags = {
    Name  = "${var.project_name}-aurora-cluster"
    Env   = var.environment
    Owner = var.owner
  }
}

# Instancia Primaria 
resource "aws_rds_cluster_instance" "aurora_primary" {
  identifier         = "${var.project_name}-aurora-primary"
  cluster_identifier = aws_rds_cluster.aurora.id
  instance_class     = var.aurora_instance_class
  engine             = aws_rds_cluster.aurora.engine
  engine_version     = aws_rds_cluster.aurora.engine_version
  publicly_accessible = false

  tags = {
    Name  = "${var.project_name}-aurora-primary"
    Env   = var.environment
    Owner = var.owner
  }
}

# Instancias de Replicas
resource "aws_rds_cluster_instance" "aurora_replicas" {
  count              = var.aurora_replica_count
  identifier         = "${var.project_name}-aurora-replica-${count.index + 1}"
  cluster_identifier = aws_rds_cluster.aurora.id
  instance_class     = var.aurora_instance_class
  engine             = aws_rds_cluster.aurora.engine
  engine_version     = aws_rds_cluster.aurora.engine_version
  publicly_accessible = false

  tags = {
    Name  = "${var.project_name}-aurora-replica-${count.index + 1}"
    Env   = var.environment
    Owner = var.owner
  }
}

#crear rol para secretmanager
resource "aws_iam_role_policy_attachment" "ecs_secrets_manager" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"  
}