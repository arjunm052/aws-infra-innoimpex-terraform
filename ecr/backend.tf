terraform {
  backend "s3" {
    bucket  = "devops-aws-terraform-tfstate"
    key     = "aws/ecr/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}
