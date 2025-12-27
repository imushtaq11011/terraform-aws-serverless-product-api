module "dynamodb" {
  source     = "./modules/dynamoDB"
  table_name = "products"
  hash_key   = "product_id"
}


module "iam" {
  source              = "./modules/IAM"
  role_name           = "lambda-product-api-role"
  dynamodb_table_arn  = module.dynamodb.table_arn
}


module "lambda" {
  source        = "./modules/Lambda"
  function_name = "product-api-lambda"
  role_arn      = module.iam.role_arn
  handler       = "app.lambda_handler"
  runtime       = "python3.10"
  source_path   = "./lambda_code"
  table_name    = module.dynamodb.table_name
}

module "api_gateway" {
  source    = "./modules/api_gateway"
  api_name  = "serverless-product-api"
  lambda_arn = module.lambda.function_arn
  depends_on = [module.lambda]
}
