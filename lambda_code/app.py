import json
import boto3
import os
from decimal import Decimal

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])

def decimal_to_int(obj):
    if isinstance(obj, Decimal):
        return int(obj)
    return obj

def response(status, body):
    return {
        "statusCode": status,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(body, default=decimal_to_int)
    }

def lambda_handler(event, context):
    http_method = event.get("httpMethod")
    path_params = event.get("pathParameters") or {}

    try:
        # CREATE PRODUCT
        if http_method == "POST":
            data = json.loads(event["body"])

            item = {
                "product_id": data["product_id"],
                "name": data["name"],
                "price": data["price"],
                "category": data["category"]
            }

            table.put_item(Item=item)
            return response(201, {"message": "Product added successfully"})

        # GET ALL PRODUCTS
        if http_method == "GET" and "product_id" not in path_params:
            result = table.scan()
            return response(200, result.get("Items", []))

        # GET SINGLE PRODUCT
        if http_method == "GET" and "product_id" in path_params:
            result = table.get_item(
                Key={"product_id": path_params["product_id"]}
            )

            if "Item" not in result:
                return response(404, {"message": "Product not available"})

            return response(200, result["Item"])

        # DELETE PRODUCT
        if http_method == "DELETE" and "product_id" in path_params:
            table.delete_item(
                Key={"product_id": path_params["product_id"]}
            )
            return response(200, {"message": "Product deleted successfully"})

        return response(400, {"message": "Invalid request"})

    except Exception as e:
        return response(500, {"error": str(e)})
