# ═══════════════════════════════════════════════════════════════
#  Terraform AWS Demo — S3 Bucket + EC2 Instance
#  Video: Terraform Basics in 10 Minutes | Beginner's Guide 2026
#
#  Prerequisites:
#    - AWS CLI configured (aws configure)
#    - Terraform >= 1.0 installed
#
#  Usage:
#    1. cp terraform.tfvars.example terraform.tfvars
#    2. Edit terraform.tfvars with your values
#    3. terraform init
#    4. terraform plan
#    5. terraform apply
#    6. terraform destroy  (when done — avoid AWS charges!)
# ═══════════════════════════════════════════════════════════════

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# ── Provider ──────────────────────────────────────────────────
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      ManagedBy   = "terraform"
      Environment = var.environment
      Project     = "terraform-basics-demo"
      Year        = "2026"
    }
  }
}

# ── Random suffix for globally unique resource names ──────────
resource "random_id" "suffix" {
  byte_length = 4
}

# ══════════════════════════════════════════════════════════════
#  S3 BUCKET
# ══════════════════════════════════════════════════════════════

resource "aws_s3_bucket" "demo" {
  bucket = "${var.project_name}-${var.environment}-${random_id.suffix.hex}"

  tags = {
    Name = "${var.project_name}-bucket"
  }
}

# Block all public access (security best practice)
resource "aws_s3_bucket_public_access_block" "demo" {
  bucket = aws_s3_bucket.demo.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable versioning so objects are not permanently deleted
resource "aws_s3_bucket_versioning" "demo" {
  bucket = aws_s3_bucket.demo.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Upload a sample object to the bucket
resource "aws_s3_object" "readme" {
  bucket  = aws_s3_bucket.demo.id
  key     = "README.txt"
  content = "This bucket was created by Terraform on 2026! 🚀\nProject: ${var.project_name}\nEnvironment: ${var.environment}"
  content_type = "text/plain"
}

# ══════════════════════════════════════════════════════════════
#  EC2 INSTANCE
# ══════════════════════════════════════════════════════════════

# Look up the latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

# Security group — allow SSH (port 22) and HTTP (port 80) inbound
resource "aws_security_group" "web" {
  name        = "${var.project_name}-${var.environment}-sg"
  description = "Security group for Terraform demo web server"

  # SSH access
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict to your IP in production!
  }

  # HTTP access
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # All outbound traffic allowed
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}

# EC2 instance with a simple web server user_data script
resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.web.id]

  # Simple startup script — installs httpd and serves a page
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1>Hello from Terraform! 🚀</h1>
    <p>Instance: $(hostname)</p>
    <p>Region: ${var.aws_region}</p>
    <p>Environment: ${var.environment}</p>
    <p>Managed by: Terraform 2026</p>" > /var/www/html/index.html
  EOF

  tags = {
    Name = "${var.project_name}-web-server"
  }
}
