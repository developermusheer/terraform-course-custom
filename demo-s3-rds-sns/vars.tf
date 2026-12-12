variable "aws_region" {
  default = "eu-west-1"
}

variable "project" {
  default = "tfdemo"
}

variable "alert_email" {
  description = "Email that receives SNS notifications (you must confirm the subscription email)"
  type        = string
}

variable "db_username" {
  default = "dbadmin"
}
