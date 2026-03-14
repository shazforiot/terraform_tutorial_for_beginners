# ═══════════════════════════════════════════════════════════════
#  Input Variables — AWS Terraform Demo
# ═══════════════════════════════════════════════════════════════

variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources in"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev, staging, prod)"
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  type        = string
  description = "Project name prefix for all resources"
  default     = "terraform-demo"

  validation {
    condition     = length(var.project_name) <= 20
    error_message = "Project name must be 20 characters or fewer (used in S3 bucket names)."
  }
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "Instance type must be t3.micro, t3.small, or t3.medium."
  }
}
