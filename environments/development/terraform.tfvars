aws_region  = "ap-south-1"
environment = "development"

#VPC Configuration
vpc_name = "mbpro-vpc"
vpc_cidr = "10.0.0.0/16"

availability_zones = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]

public_subnets  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
private_subnets = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
# db_subnets      = ["10.0.7.0/24", "10.0.8.0/24", "10.0.9.0/24"]

enable_nat_gateway      = true
single_nat_gateway      = true
enable_vpn_gateway      = false
enable_dns_support      = true
enable_dns_hostnames    = true
map_public_ip_on_launch = true

vpc_tags = {
  Environment = "development"
  Owner       = "DevOps Team"
}

private_subnet_tags = {
  type                              = "private"
  "kubernetes.io/role/internal-elb" = "1"
}

public_subnet_tags = {
  type                     = "public"
  "kubernetes.io/role/elb" = "1"
}

#EKS Config
iam_name        = "EKS-Worker-Node-Role"
iam_policy_arns = ["arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore", "arn:aws:iam::aws:policy/AmazonEC2FullAccess", "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy", "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"]

cluster_name    = "eks-cluster"
cluster_version = "1.31"
create_iam_role = true

cluster_endpoint_private_access = true
cluster_endpoint_public_access  = true

cluster_addons = {
  eks-pod-identity-agent = {}
}

eks_tags = {
  Environment = "development"
  Terraform   = "true"
}


#Access Entries for EKS Cluster
access_entries = [
  {
    kubernetes_groups = []
    principal_arn     = "arn:aws:iam::058264479667:user/arjun"
    policy_associations = {
      example = {
        policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
        access_scope = {
          type = "cluster"
        }
      }
    }
  }
]

#Node Group Configuration
ami_type       = "AL2_x86_64"
capacity_type  = "SPOT"
disk_size      = 20
instance_types = ["t3.medium"]

ec2_ssh_key               = "eks-keypair"
source_security_group_ids = ["sg-12345678"]

desired_size    = 1
min_size        = 1
max_size        = 3
max_unavailable = 1

node_group_tags = {
  Environment = "development"
  Terraform   = "true"
}

#EKS Add Ons Config
aws_alb_controller_version = "1.8.1"

cluster_autoscaler_version = "9.43.2"

ebs_csi_version = "v1.32.0-eksbuild.1"

metrics_server_version = "3.12.2"

#ECR Registry
ecr_repository_name = "full-stack-app-repo"
image_tag_mutability = "MUTABLE"
scan_on_push = false
encryption_type = "AES256"

#RDS
identifier = "app-db"
engine_version = "8.0"
instance_class = "db.t3.micro"
allocated_storage = 5

db_name  = "crud"
username = "admin"
manage_master_user_password = true
port     = 3306

iam_database_authentication_enabled = false

maintenance_window = "Mon:00:00-Mon:03:00"
backup_window      = "03:00-06:00"

monitoring_interval    = 30
monitoring_role_name   = "MyRDSMonitoringRole"
create_monitoring_role = true

tags = {
  Owner       = "arjun"
  Environment = "development"
}

create_db_subnet_group = true

family               = "mysql8.0"
major_engine_version = "8.0"
deletion_protection  = false

parameters = [
  {
    name  = "character_set_client"
    value = "utf8mb4"
  },
  {
    name  = "character_set_server"
    value = "utf8mb4"
  }
]








