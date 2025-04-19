terraform {
  backend "s3" {
    bucket       = "mbpro-terraform-tfstate"
    key          = "aws/vpc/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
