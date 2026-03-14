# Terraform Demo Code
**Video:** Terraform Basics in 10 Minutes | Beginner's Guide 2026

---

## 📁 Project Structure

```
demo/
├── local-demo/          ← Start here! No cloud account needed
│   └── main.tf
└── aws-demo/            ← Real AWS deployment
    ├── main.tf          (S3 bucket + EC2 instance)
    ├── variables.tf
    ├── outputs.tf
    └── terraform.tfvars.example
```

---

## 🚀 Demo 1: Local Demo (No Cloud Required)

The perfect starting point. Creates files on your local machine — no AWS account, no costs.

### Prerequisites
- [Terraform installed](https://developer.hashicorp.com/terraform/downloads) (>= 1.0)

### Steps

```bash
# 1. Navigate to local-demo directory
cd local-demo

# 2. Initialize Terraform (downloads the local provider)
terraform init

# 3. Preview what will be created
terraform plan

# 4. Create the files
terraform apply
# Type "yes" when prompted

# 5. Check the output directory
ls output/
# You'll see: hello.txt, config.json, .env

# 6. See Terraform outputs
terraform output

# 7. Clean up when done
terraform destroy
# Type "yes" when prompted
```

### Expected Output After Apply
```
Apply complete! Resources: 3 added, 0 changed, 0 destroyed.

Outputs:

hello_file_path = "./output/hello.txt"
config_file_path = "./output/config.json"
file_count = "3 files created by Terraform 🎉"
```

---

## ☁️ Demo 2: AWS Demo (S3 + EC2)

Deploys a real S3 bucket with versioning and an EC2 web server on AWS.

### Prerequisites
1. [AWS Account](https://aws.amazon.com/free/) (Free tier eligible)
2. [AWS CLI installed and configured](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
3. [Terraform installed](https://developer.hashicorp.com/terraform/downloads) (>= 1.0)

### Configure AWS CLI
```bash
aws configure
# Enter your AWS Access Key ID
# Enter your AWS Secret Access Key
# Default region: us-east-1
# Default output: json

# Verify it works
aws sts get-caller-identity
```

### Steps

```bash
# 1. Navigate to aws-demo directory
cd aws-demo

# 2. Copy the example vars file
cp terraform.tfvars.example terraform.tfvars

# 3. (Optional) Edit terraform.tfvars to customize
#    Default values work fine for a quick demo

# 4. Initialize Terraform (downloads AWS provider ~100MB)
terraform init

# 5. Preview the plan — ALWAYS review this!
terraform plan

# 6. Deploy to AWS
terraform apply
# Type "yes" when prompted
# Wait ~1-2 minutes for EC2 to be ready

# 7. View outputs
terraform output

# 8. Test the web server (wait 60s for user_data to finish)
terraform output web_server_url
# Open the URL in your browser — you'll see "Hello from Terraform!"

# ──────────────────────────────────────────────────────────
# ⚠️  IMPORTANT: CLEAN UP to avoid AWS charges!
# ──────────────────────────────────────────────────────────
# 9. Destroy all resources when done
terraform destroy
# Type "yes" when prompted
```

### Expected Resources Created
| Resource | Type | Approx Cost |
|----------|------|-------------|
| S3 Bucket | `aws_s3_bucket` | ~$0/mo (free tier) |
| EC2 Instance | `aws_instance` (t3.micro) | ~$0/mo (free tier) |
| Security Group | `aws_security_group` | Free |
| S3 Object | `aws_s3_object` | Free |

> **Free Tier:** New AWS accounts get 750 hours of t3.micro per month and 5GB S3 storage for 12 months. This demo fits within the free tier.

### Expected Output After Apply
```
Apply complete! Resources: 7 added, 0 changed, 0 destroyed.

Outputs:

ami_used       = "al2023-ami-2023.6.20260101.0-kernel-6.1-x86_64"
ec2_instance_id = "i-0abc123def456789"
ec2_public_ip   = "54.123.45.67"
s3_bucket_arn   = "arn:aws:s3:::terraform-demo-dev-a1b2c3d4"
s3_bucket_name  = "terraform-demo-dev-a1b2c3d4"
web_server_url  = "http://54.123.45.67"
summary = {
  "bucket"        = "terraform-demo-dev-a1b2c3d4"
  "environment"   = "dev"
  "instance_ip"   = "54.123.45.67"
  "instance_type" = "t3.micro"
  "region"        = "us-east-1"
}
```

---

## 🔧 Useful Terraform Commands

```bash
# Format your code
terraform fmt

# Validate your configuration
terraform validate

# Show current state
terraform state list
terraform state show aws_instance.web

# See detailed plan output
terraform plan -out=tfplan
terraform show tfplan

# Apply a saved plan
terraform apply tfplan

# Import existing resources into state
terraform import aws_s3_bucket.demo my-existing-bucket

# Refresh state from real infrastructure
terraform refresh
```

---

## 📋 .gitignore for Terraform Projects

```gitignore
# Provider binaries
.terraform/

# State files (may contain secrets)
*.tfstate
*.tfstate.*

# Variable files (may contain secrets)
*.tfvars
!*.tfvars.example

# Crash logs
crash.log
crash.*.log

# Planned output (binary)
*.tfplan

# Override files
override.tf
override.tf.json
*_override.tf
*_override.tf.json

# .terraform.lock.hcl SHOULD be committed
# (it pins provider versions for your team)
```

---

## 📖 Next Steps

1. **Remote State** — Store your state in S3 + DynamoDB
2. **Terraform Workspaces** — Manage dev/staging/prod with one config
3. **Terraform Modules** — Reuse infrastructure patterns
4. **Terraform Cloud** — Free hosted remote state + CI/CD
5. **Terragrunt** — DRY wrapper for Terraform at scale

---

*Made with ❤️ for the Terraform Basics tutorial — 2026*
