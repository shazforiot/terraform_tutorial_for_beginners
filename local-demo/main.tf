# ═══════════════════════════════════════════════════════════════
#  Terraform Local Demo — No Cloud Account Required
#  Perfect for: First-time Terraform learners
#  Run with: terraform init && terraform plan && terraform apply
# ═══════════════════════════════════════════════════════════════

terraform {
  required_version = ">= 1.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# ── Resource 1: Create a simple text file ──────────────────────
resource "local_file" "hello" {
  content  = "Hello from Terraform! 🚀\nBuilt with Infrastructure as Code on 2026.\n"
  filename = "${path.module}/output/hello.txt"
}

# ── Resource 2: Create a JSON config file ─────────────────────
resource "local_file" "config" {
  content = jsonencode({
    app         = "my-terraform-app"
    environment = "development"
    version     = "1.0.0"
    managed_by  = "terraform"
    created_at  = "2026"
    features = {
      iac_enabled  = true
      auto_deploy  = false
      multi_cloud  = true
    }
  })
  filename        = "${path.module}/output/config.json"
  file_permission = "0644"
}

# ── Resource 3: Create a .env file ────────────────────────────
resource "local_sensitive_file" "env_file" {
  content  = <<-EOT
    APP_NAME=my-terraform-app
    ENVIRONMENT=development
    VERSION=1.0.0
    MANAGED_BY=terraform
  EOT
  filename = "${path.module}/output/.env"
}

# ── Outputs ───────────────────────────────────────────────────
output "hello_file_path" {
  description = "Path to the generated hello.txt"
  value       = local_file.hello.filename
}

output "config_file_path" {
  description = "Path to the generated config.json"
  value       = local_file.config.filename
}

output "file_count" {
  description = "Total files managed by Terraform"
  value       = "3 files created by Terraform 🎉"
}
