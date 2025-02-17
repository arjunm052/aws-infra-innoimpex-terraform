terraform {
  backend "s3" {
    bucket  = "devops-aws-terraform-tfstate"
    key     = "aws/rds/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}
