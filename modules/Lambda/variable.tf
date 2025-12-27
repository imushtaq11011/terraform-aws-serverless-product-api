variable "function_name" {
  type        = string
  description = "Lambda function name"
}

variable "role_arn" {
  type        = string
  description = "IAM role ARN for Lambda"
}

variable "handler" {
  type        = string
  description = "Lambda handler"
}

variable "runtime" {
  type        = string
  description = "Lambda runtime"
}

variable "source_path" {
  type        = string
  description = "Path to lambda source code"
}

variable "table_name" {
  type        = string
  description = "DynamoDB table name"
}
