data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = "learn-devops-terraform-tfstate-mbpro"
    key     = "aws/vpc/terraform.tfstate"
    region  = "ap-south-1"
  }
}