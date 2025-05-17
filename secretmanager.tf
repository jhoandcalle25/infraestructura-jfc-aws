resource "aws_secretsmanager_secret" "aurora_credentials" {
  name                    = "${var.project_name}-aurora-credentials"
  description             = "Credenciales para el cluster Aurora"
  recovery_window_in_days = 30

  tags = {
    Name  = "${var.project_name}-aurora-secret"
    Env   = var.environment
    Owner = var.owner
  }
}

resource "aws_secretsmanager_secret_version" "aurora_credentials" {
  secret_id = aws_secretsmanager_secret.aurora_credentials.id
  secret_string = jsonencode({
    username = var.db_master_username
    password = var.db_master_password
  })
}