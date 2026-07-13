provider "aws" {
  region = "us-east-2"
}

module "github_runner" {
  source = "../.."

  name      = "github-runner"
  subnet_id = "subnet-d0835e9d"
  vpc_id    = "vpc-aebde3d4"

  ssh_cidr_blocks = ["203.0.113.0/24"]

  github_repo_url     = "https://github.com/KasiDandu/ec2-runner"
  github_runner_token = var.github_runner_token
}

variable "github_runner_token" {
  type      = string
  sensitive = true
}

output "instance_public_ip" {
  value = module.github_runner.public_ip
}
