variable "region" {
  description = "AWS region for the S3 bucket (CloudFront itself is global)"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name, used for resource names and tags"
  type        = string
  default     = "project2"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,28}[a-z0-9]$", var.project_name))
    error_message = "project_name must be 3-30 characters: lowercase letters, digits and hyphens, not starting or ending with a hyphen."
  }
}

variable "environment" {
  description = "Deployment environment, used for resource names and tags"
  type        = string
  default     = "production"

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,14}[a-z0-9])?$", var.environment))
    error_message = "environment must be 1-16 characters: lowercase letters, digits and hyphens, not starting or ending with a hyphen."
  }
}

variable "domain_name" {
  description = "Optional custom domain. Requires an already issued ACM certificate for this name in us-east-1. Leave empty to use the *.cloudfront.net domain."
  type        = string
  default     = ""
}

variable "github_owner" {
  description = "GitHub account that owns the repository allowed to deploy"
  type        = string
  default     = "Valdo20"
}

variable "github_owner_id" {
  description = "Numeric ID of the GitHub owner (owner.id from https://api.github.com/repos/OWNER/REPO)"
  type        = string
  default     = "147769432"
}

variable "github_repo" {
  description = "Name of the GitHub repository allowed to deploy"
  type        = string
  default     = "Ultimate-Agentic-DevOps-with-Claude-Code"
}

variable "github_repo_id" {
  description = "Numeric ID of the GitHub repository (id from https://api.github.com/repos/OWNER/REPO)"
  type        = string
  default     = "1421463897"
}

variable "github_branch" {
  description = "Branch allowed to deploy"
  type        = string
  default     = "main"
}
