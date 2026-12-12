output "s3_bucket_name" {
  value = aws_s3_bucket.app.bucket
}

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "rds_password_secret_arn" {
  description = "Secrets Manager secret holding the DB master password"
  value       = aws_db_instance.mysql.master_user_secret[0].secret_arn
}
