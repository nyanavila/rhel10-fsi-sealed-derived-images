#!/usr/bin/env bash
set -euo pipefail

APP_TAG="internal-registry.bank.local/fsi/payment-node:v2.4.0"

echo "=================================================================="
echo "  [TIER 2] Building Derived Workload Container: ${APP_TAG}"
echo "=================================================================="

# Build the derived image layered on top of the sealed base
podman build -t "${APP_TAG}" -f tier2-derived-payment-app/Containerfile.derived-payment-app .

echo -e "\n--> Derived Workload Image compiled successfully."
echo "--> Ready to push to registry and deploy to fleet:"
echo "    podman push ${APP_TAG}"
