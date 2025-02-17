variable "environment" {
  description = "Environment Name"
  type        = string
}

variable "identifier" {
  type        = string
  description = "RDS identifier"
  default     = "demodb"
}

variable "engine_version" {
  type        = string
  description = "MySQL engine version"
  default     = "8.0"
}

variable "instance_class" {
  type        = string
  description = "RDS instance class"
  default     = "db.t3a.large"
}

variable "allocated_storage" {
  type        = number
  description = "Allocated storage in GB"
  default     = 5
}

variable "db_name" {
  type        = string
  description = "Database name"
  default     = "demodb"
}

variable "username" {
  type        = string
  description = "Master username"
  default     = "user"
}

variable "manage_master_user_password" {
  type        = bool
  description = "Manage Master User Password in Secrets Manager"
  default     = true
}

variable "port" {
  type        = number
  description = "Database port"
  default     = 3306
}

variable "iam_database_authentication_enabled" {
  type        = bool
  description = "Enable IAM authentication for RDS"
  default     = true
}

# variable "vpc_security_group_ids" {
#   type        = list(string)
#   description = "List of security group IDs"
# }

variable "maintenance_window" {
  type        = string
  description = "Preferred maintenance window"
  default     = "Mon:00:00-Mon:03:00"
}

variable "backup_window" {
  type        = string
  description = "Preferred backup window"
  default     = "03:00-06:00"
}

variable "monitoring_interval" {
  type        = number
  description = "Monitoring interval"
  default     = 30
}

variable "monitoring_role_name" {
  type        = string
  description = "Monitoring role name"
  default     = "MyRDSMonitoringRole"
}

variable "create_monitoring_role" {
  type        = bool
  description = "Create monitoring role"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Tags for RDS instance"
  default = {
    Owner       = "user"
    Environment = "dev"
  }
}

variable "create_db_subnet_group" {
  type        = bool
  description = "Whether to create a DB subnet group"
  default     = true
}

# variable "subnet_ids" {
#   type        = list(string)
#   description = "List of subnet IDs"
# }

variable "family" {
  type        = string
  description = "DB parameter group family"
  default     = "mysql8.0"
}

variable "major_engine_version" {
  type        = string
  description = "Major engine version"
  default     = "8.0"
}

variable "deletion_protection" {
  type        = bool
  description = "Enable deletion protection"
  default     = true
}

variable "parameters" {
  type = list(object({
    name  = string
    value = string
  }))
  description = "Database parameters"
}
