terraform {
  required_providers {
    aws={
        source  = "hashicorp/aws"
    }
  }
  backend "s3" {
    bucket = "djvjv1244bucket"
    key = "terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "terraform-lock-table"
    encrypt = true
  }
  # make sure this backend s3 block apply after the s3 bucket and dynamodb table
}


provider "aws" {
  region = "us-east-1"
}

resource "aws_dynamodb_table" "mytable" {
  name = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

}

resource "aws_s3_bucket" "mybucket" {
    bucket = "djvjv1244bucket"
    tags = {
      "name" = "unique"
    }
}