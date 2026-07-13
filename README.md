# github-runner-ec2-terraform

Terraform module that launches an EC2 instance (Ubuntu 22.04) and, via user data,
installs Terraform, Terragrunt, and a self-hosted GitHub Actions runner registered
against a given repo.

## Usage

```hcl
module "github_runner" {
  source = "github.com/<you>/github-runner-ec2-terraform"

  subnet_id = "subnet-xxxxxxxx"
  vpc_id    = "vpc-xxxxxxxx"

  github_repo_url     = "https://github.com/my-org/my-repo"
  github_runner_token = var.github_runner_token # generate right before apply, it expires fast
}
```

See [examples/basic](examples/basic) for a runnable example.

## Notes

- `github_runner_token` is a short-lived registration token — generate it via the
  GitHub API/UI (`POST /repos/{owner}/{repo}/actions/runners/registration-token`)
  immediately before running `terraform apply`.
- Set `enable_ssm = true` (default) to reach the instance via SSM Session Manager
  instead of opening SSH. Set `ssh_cidr_blocks` if you also want SSH access.
- Override `ami_id` to pin a specific AMI instead of using the latest Ubuntu 22.04.

## Inputs / Outputs

Run `terraform-docs .` or see [variables.tf](variables.tf) and [outputs.tf](outputs.tf).
