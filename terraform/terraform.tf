terraform {
    required_providers {
      aws={
        source = "hashicorp/aws"
        version= "6.21.0"
      }
    }

    backend "s3"{
      bucket="mys3bucket5332"
      key="terraform.tfstate"
      dynamodb_table="mydynamodb-table"
      region="us-east-2"


    }
}