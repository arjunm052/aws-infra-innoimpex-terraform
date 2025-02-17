resource "aws_ecr_repository" "my_private_ecr" {
  name = var.ecr_repository_name

  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  encryption_configuration {
    encryption_type = var.encryption_type
  }

  tags = {
    Environment = var.environment
  }
}
