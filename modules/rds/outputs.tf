output "endpoint" { value = aws_db_instance.default.address }
output "secret_arn" { value = aws_secretsmanager_secret.db_secret.arn }
