variable "name" {
  description = "Name prefix used for the instance, security group, and IAM role."
  type        = string
  default     = "github-runner"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.medium"
}

variable "ami_id" {
  description = "AMI ID to use. Defaults to the latest Ubuntu 22.04 LTS (amd64) AMI when left null."
  type        = string
  default     = null
}

variable "subnet_id" {
  description = "Subnet ID to launch the instance into."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID used to create the security group."
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name for SSH access. Leave null if only using SSM Session Manager."
  type        = string
  default     = null
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH into the instance on port 22. Leave empty to disable inbound SSH."
  type        = list(string)
  default     = []
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB."
  type        = number
  default     = 30
}

variable "enable_ssm" {
  description = "Attach an IAM instance profile with AmazonSSMManagedInstanceCore so the instance is reachable via SSM Session Manager."
  type        = bool
  default     = true
}

variable "terraform_version" {
  description = "Terraform version to install."
  type        = string
  default     = "1.9.5"
}

variable "terragrunt_version" {
  description = "Terragrunt version to install."
  type        = string
  default     = "0.67.4"
}

variable "runner_version" {
  description = "GitHub Actions runner version to install."
  type        = string
  default     = "2.319.1"
}

variable "github_repo_url" {
  description = "URL of the GitHub repo (or org) the runner registers against, e.g. https://github.com/my-org/my-repo."
  type        = string
}

variable "github_runner_token" {
  description = "Registration token for the GitHub Actions runner. Generate it via the GitHub API/UI immediately before apply, since it expires quickly."
  type        = string
  sensitive   = true
}

variable "runner_name" {
  description = "Name the runner registers under. Defaults to var.name."
  type        = string
  default     = null
}

variable "runner_labels" {
  description = "Comma-separated labels applied to the runner."
  type        = string
  default     = "self-hosted,linux,x64"
}

variable "tags" {
  description = "Additional tags applied to all resources."
  type        = map(string)
  default     = {}
}
