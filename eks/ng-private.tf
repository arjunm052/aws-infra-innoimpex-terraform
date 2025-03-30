# Data source to fetch latest EKS-optimized AMI
data "aws_ami" "eks_optimized" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amazon-eks-node-${var.cluster_version}-v*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Custom Launch Template with IMDSv2 enabled
resource "aws_launch_template" "eks_node_template" {
  name_prefix   = "eks-node-template-"
  image_id      = data.aws_ami.eks_optimized.id  # Replace with appropriate EKS-optimized AMI
  instance_type = "t3.medium"     # Adjust instance type as needed

  # Enable IMDSv2
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"  # Enforces IMDSv2
    http_put_response_hop_limit = 2
  }

  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 20    # Size in GiB
      volume_type = "gp3" # General Purpose SSD
    }
  }

  # Optional: Add user data for node configuration
  user_data = base64encode(<<-EOF
              #!/bin/bash
              set -o xtrace
              /etc/eks/bootstrap.sh ${var.cluster_name}
              EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "eks-node"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_eks_node_group" "eks_ng_private" {
  depends_on   = [module.eks]
  cluster_name = var.cluster_name

  node_group_name = "${var.environment}-eks-ng-private"
  node_role_arn   = aws_iam_role.eks-node-role.arn
  subnet_ids      = data.terraform_remote_state.vpc.outputs.private_subnets

  launch_template {
    id      = aws_launch_template.eks_node_template.id
    version = aws_launch_template.eks_node_template.latest_version
  }

  # ami_type       = var.ami_type
  # capacity_type  = var.capacity_type
  # disk_size      = var.disk_size
  # instance_types = var.instance_types

  # remote_access {
  #   ec2_ssh_key               = var.ec2_ssh_key
  #   source_security_group_ids = [aws_security_group.ssh_sg.id]
  # }

  scaling_config {
    desired_size = var.desired_size
    min_size     = var.min_size
    max_size     = var.max_size
  }

  update_config {
    max_unavailable = var.max_unavailable
  }

  tags = var.node_group_tags
}
