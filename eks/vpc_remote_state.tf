data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = "devops-aws-terraform-tfstate"
    key     = "aws/vpc/terraform.tfstate"
    region  = "ap-south-1"
  }
}
