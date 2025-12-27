variable "role_name" {
  type        = string
  description = "IAM role name for Lambda"
}

variable "dynamodb_table_arn" {
  type        = string
  description = "DynamoDB table ARN"
}
