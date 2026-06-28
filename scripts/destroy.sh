#!/usr/bin/env bash
set -e

echo "========================================================"
echo " Starting Enterprise DevOps Stack Automated Destruction"
echo "========================================================"

cd monitoring-project/terraform
echo "--> Executing Terraform Destroy..."
terraform destroy -auto-approve

cd ../..
echo "========================================================"
echo " Infrastructure Successfully Destroyed!"
echo "========================================================"
