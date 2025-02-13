terraform {
  backend "s3" {
    bucket  = "learn-devops-terraform-tfstate-mbpro"
    key     = "aws-eks/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}
