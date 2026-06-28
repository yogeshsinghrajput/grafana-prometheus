#!/usr/bin/env bash
set -e

echo "=== Validating SSH Connectivity across Security Boundaries ==="

TF_DIR="monitoring-project/terraform"
BASTION_IP=$(cd ${TF_DIR} && terraform output -raw bastion_public_ip)
MONITORING_IP=$(cd ${TF_DIR} && terraform output -raw monitoring_private_ip)

echo "Testing Bastion SSH Connectivity (${BASTION_IP})..."
ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 ubuntu@${BASTION_IP} "echo Bastion Reachable"

echo "Testing Private Monitoring Server SSH Connectivity via Bastion (${MONITORING_IP})..."
ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 -J ubuntu@${BASTION_IP} ubuntu@${MONITORING_IP} "echo Monitoring Server Reachable"

echo "SSH Connectivity Checks Passed!"
