#!/bin/bash
set -euxo pipefail

apt-get update -y
apt-get install -y unzip curl jq git make

# --- AWS CLI v2 ---
# Not the same as the credentials aws-actions/configure-aws-credentials sets up in a workflow --
# that action only exports credentials as env vars, it doesn't install the CLI binary itself.
# Any workflow step that shells out to `aws` (e.g. `aws s3api ...`) needs this present.
curl -fsSL -o /tmp/awscliv2.zip "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
unzip -o /tmp/awscliv2.zip -d /tmp
/tmp/aws/install
rm -rf /tmp/awscliv2.zip /tmp/aws

# --- Terraform ---
curl -fsSL -o /tmp/terraform.zip \
  "https://releases.hashicorp.com/terraform/${terraform_version}/terraform_${terraform_version}_linux_amd64.zip"
unzip -o /tmp/terraform.zip -d /usr/local/bin
rm -f /tmp/terraform.zip

# --- Terragrunt ---
curl -fsSL -o /usr/local/bin/terragrunt \
  "https://github.com/gruntwork-io/terragrunt/releases/download/v${terragrunt_version}/terragrunt_linux_amd64"
chmod +x /usr/local/bin/terragrunt

# --- GitHub Actions runner ---
id -u github-runner &>/dev/null || useradd -m -s /bin/bash github-runner
mkdir -p /home/github-runner/actions-runner
cd /home/github-runner/actions-runner

curl -fsSL -o actions-runner.tar.gz \
  "https://github.com/actions/runner/releases/download/v${runner_version}/actions-runner-linux-x64-${runner_version}.tar.gz"
tar xzf actions-runner.tar.gz
rm -f actions-runner.tar.gz
chown -R github-runner:github-runner /home/github-runner/actions-runner

sudo -u github-runner ./config.sh \
  --url "${github_repo_url}" \
  --token "${github_runner_token}" \
  --name "${runner_name}" \
  --labels "${runner_labels}" \
  --unattended \
  --replace

./svc.sh install github-runner
./svc.sh start
