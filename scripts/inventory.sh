#!/usr/bin/env bash
set -e

echo "=== Generating Dynamic Ansible Inventory from Terraform Outputs ==="

TF_DIR="monitoring-project/terraform"
INV_FILE="monitoring-project/ansible/inventory/hosts.yml"

BASTION_IP=$(cd ${TF_DIR} && terraform output -raw bastion_public_ip)
MONITORING_IP=$(cd ${TF_DIR} && terraform output -raw monitoring_private_ip)

cat <<EOF > ${INV_FILE}
all:
  children:
    bastion:
      hosts:
        bastion_host:
          ansible_host: ${BASTION_IP}
          ansible_user: ubuntu
    monitoring:
      hosts:
        monitoring_server:
          ansible_host: ${MONITORING_IP}
          ansible_user: ubuntu
          ansible_ssh_common_args: '-o ProxyCommand="ssh -W %h:%p -q ubuntu@${BASTION_IP}"'
EOF

echo "Ansible inventory successfully generated at ${INV_FILE}:"
cat ${INV_FILE}
