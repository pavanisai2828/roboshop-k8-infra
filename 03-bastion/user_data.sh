#!/bin/bash
set -e
dnf install  -y curl unzip
# Install AWS CLI v2
cd /tmp
curl -fsSLo awscliv2.zip \
  "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"

unzip -q awscliv2.zip
./aws/install --update

# Install kubectl matching the EKS Kubernetes 1.37 cluster
curl -fsSLo /usr/local/bin/kubectl \
  "https://dl.k8s.io/release/v1.37.1/bin/linux/amd64/kubectl"

chmod +x /usr/local/bin/kubectl

# Verify installations
aws --version
kubectl version --client


# Install Helm
echo "Installing Helm..."

curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Verify Helm installation
if command -v helm &> /dev/null; then
    echo "Helm installed successfully"
    helm version
else
    echo "Helm installation failed"
    exit 1
fi


echo "Bastion tools installation completed"

# Install Terraform
dnf install -y yum-utils

yum-config-manager --add-repo \
https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo

dnf install -y terraform

terraform --version