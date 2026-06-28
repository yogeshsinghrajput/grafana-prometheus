#!/usr/bin/env bash
set -e

echo "========================================================"
echo " Starting Enterprise DevOps Stack Automated Deployment"
echo "========================================================"

cd monitoring-project/terraform
echo "--> Step 1: Terraform Init & Apply"
terraform init
terraform apply -auto-approve

cd ../..
echo "--> Step 2: Generating Dynamic Ansible Inventory"
bash monitoring-project/scripts/inventory.sh

echo "--> Step 3: Validating Network & SSH Connectivity"
bash monitoring-project/scripts/validate.sh

echo "--> Step 4: Executing Ansible Configuration Playbooks"
cd monitoring-project/ansible
ansible-playbook -i inventory/hosts.yml playbooks/site.yml

cd ../..
echo "--> Step 5: Service Verification & Endpoint Checks"
bash monitoring-project/scripts/healthcheck.sh

echo "========================================================"
echo " Deployment Successfully Completed!"
echo "========================================================"
