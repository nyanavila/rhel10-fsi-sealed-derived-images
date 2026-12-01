#!/usr/bin/env bash
set -euo pipefail

SATELLITE_HOST="${SATELLITE_HOST:-satellite.bank.internal}"
ORG_PREFIX="${ORG_PREFIX:-fsi_bank-rhel10_bootc}"
APP_TAG="${SATELLITE_HOST}/${ORG_PREFIX}-payment-node:v2.4.0"

echo "=================================================================="
echo "  [TIER 2] Building Derived Workload Container: ${APP_TAG}"
echo "=================================================================="

# Build the derived image layered on top of the Satellite-hosted sealed base
podman build -t "${APP_TAG}" -f tier2-derived-payment-app/Containerfile.derived-payment-app .

echo -e "\n--> Derived Workload Image compiled successfully."
echo "--> Pushing to Red Hat Satellite registry (${SATELLITE_HOST})..."
podman push "${APP_TAG}"
