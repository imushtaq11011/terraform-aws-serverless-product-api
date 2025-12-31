# Serverless Product API using AWS and Terraform

## Project Overview
This project implements a serverless Product API using AWS services.
The infrastructure is fully managed using Terraform (Infrastructure as Code).

The API allows users to request product information.
If the product exists in the database, the API returns product details.
If the product does not exist, the API returns a proper error message.

This project is designed to demonstrate real-world serverless architecture
and cloud automation skills for job and internship purposes.

---

## Architecture Summary
The project follows a serverless architecture:

- API Gateway receives HTTP requests
- AWS Lambda processes the request
- DynamoDB stores product data
- Terraform provisions and manages all resources

---

## AWS Services Used
- AWS Lambda
- Amazon API Gateway (REST API)
- Amazon DynamoDB
- AWS IAM
- Amazon CloudWatch
- Terraform

---

## Project Features
- Fully serverless architecture
- Infrastructure as Code using Terraform
- No server management required
- Scalable and cost-efficient
- Secure IAM-based access
- JSON-based API responses

---

## Project Structure
```text
.
root-project-folder
│
├── modules
│ ├── lambda
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ ├── outputs.tf
│ │
│ ├── api_gateway
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ ├── outputs.tf
│ │
│ ├── dynamodb
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ ├── outputs.tf
│
├── main.tf
├── variables.tf
├── provider.tf
├── README.md
├── .gitignore


---

## How the API Works
1. User sends a request with product_id
2. API Gateway forwards the request to Lambda
3. Lambda checks DynamoDB table
4. If product exists, product data is returned
5. If product does not exist, an error message is returned

---

## Example API Request
Request body:


{
"product_id": "P001"
}


## Example API Response (Success)


{
"product_id": "P001",
"name": "Laptop",
"price": "1200",
"category": "Electronics"
}



## Example API Response (Product Not Found)


{
"message": "Product not available"
}


---

## Terraform Usage

### Initialize Terraform


terraform init


### Preview Infrastructure Changes


terraform plan


### Apply Infrastructure


terraform apply


### Destroy Infrastructure


terraform destroy


---

## DynamoDB Testing (AWS CLI Example)
Insert item:


aws dynamodb put-item
--table-name product
--item '{"product_id":{"S":"P001"},"name":{"S":"Laptop"},"price":{"N":"1200"},"category":{"S":"Electronics"}}'
--region ap-south-1


Check items:


aws dynamodb scan --table-name product --region ap-south-1


---

## Security
- IAM roles follow least privilege principle
- Lambda permissions are restricted to required services only
- No hard-coded credentials in the project

---
## Screenshots
Screenshots are available in the screenshots folder showing:
- Terraform deployment
- DynamoDB items
- Lambda function
- API Gateway configuration
- Lambda test results
- Item added succuessfully in db Table

## Learning Outcomes
- Serverless architecture design
- Terraform module structure
- API Gateway and Lambda integration
- DynamoDB data handling
- Real-world cloud deployment workflow

---

## Author
MUSHTAQ KHAN
Cloud Engineer
This project is created for learning, portfolio, and job preparation purposes.
