variable "environment" {
  description = "The name of the Environment"
  type        = string
}


variable "ecr_repository_name" {
  description = "The name of the ECR repository"
  type        = string
}

variable "image_tag_mutability" {
  description = "The tag mutability setting for the repository. Can be 'MUTABLE' or 'IMMUTABLE'"
  type        = string
  default     = "MUTABLE"
}

variable "scan_on_push" {
  description = "Whether to scan images on push"
  type        = bool
  default     = true
}

variable "encryption_type" {
  description = "The encryption type for the repository. Can be 'AES256' or 'KMS'"
  type        = string
  default     = "AES256"
}

variable "tags" {
  description = "A map of tags to assign to the ECR repository"
  type        = map(string)
  default     = {}
}