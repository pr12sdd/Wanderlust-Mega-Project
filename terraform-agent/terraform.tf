terraform {
    required_providers {
      aws={
        source="hashicorp/aws"
        version="6.21.0"
      }
    }

    # backend "s3"{
    #     bucket="mys3bucket5332"
    #     region="us-east-2"
    #     dynamodb_table="mydynamodb-table"
    #     key="terraform.tfstate"
    # }
}