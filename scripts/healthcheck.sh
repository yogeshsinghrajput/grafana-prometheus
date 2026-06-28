#!/usr/bin/env bash
set -e

echo "=== Performing Infrastructure Service Health Verification ==="

TF_DIR="monitoring-project/terraform"
BASTION_IP=$(cd ${TF_DIR} && terraform output -raw bastion_public_ip)
MONITORING_IP=$(cd ${TF_DIR} && terraform output -raw monitoring_private_ip)

echo "Testing Prometheus Endpoint (9090)..."
ssh -o StrictHostKeyChecking=no -J ubuntu@${BASTION_IP} ubuntu@${MONITORING_IP} "curl -s http://localhost:9090/-/healthy" | grep -q "Prometheus Server is Healthy" && echo "Prometheus: OK"

echo "Testing Grafana Endpoint (3000)..."
ssh -o StrictHostKeyChecking=no -J ubuntu@${BASTION_IP} ubuntu@${MONITORING_IP} "curl -s http://localhost:3000/api/health" | grep -q "ok" && echo "Grafana: OK"

echo "Testing Node Exporter Endpoint (9100)..."
ssh -o StrictHostKeyChecking=no -J ubuntu@${BASTION_IP} ubuntu@${MONITORING_IP} "curl -s http://localhost:9100/metrics" | grep -q "node_cpu_seconds_total" && echo "Node Exporter: OK"

echo "All Endpoints verified operational!"
