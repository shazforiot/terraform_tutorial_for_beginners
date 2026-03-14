# ═══════════════════════════════════════════════════════════════
#  Output Values — AWS Terraform Demo
# ═══════════════════════════════════════════════════════════════

output "s3_bucket_name" {
  description = "Name of the S3 bucket created by Terraform"
  value       = aws_s3_bucket.demo.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.demo.arn
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 web server"
  value       = aws_instance.web.public_ip
}

output "web_server_url" {
  description = "URL to access the web server"
  value       = "http://${aws_instance.web.public_ip}"
}

output "ami_used" {
  description = "Amazon Linux AMI that was selected"
  value       = data.aws_ami.amazon_linux.name
}

output "summary" {
  description = "Deployment summary"
  value = {
    environment   = var.environment
    region        = var.aws_region
    bucket        = aws_s3_bucket.demo.id
    instance_ip   = aws_instance.web.public_ip
    instance_type = aws_instance.web.instance_type
  }
}
