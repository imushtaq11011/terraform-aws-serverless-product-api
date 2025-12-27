variable "api_name" {
  type        = string
  description = "API Gateway name"
}

variable "lambda_arn" {
  type        = string
  description = "Lambda function ARN to integrate"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}


