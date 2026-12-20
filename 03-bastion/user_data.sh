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

echo "Bastion tools installation completed"
