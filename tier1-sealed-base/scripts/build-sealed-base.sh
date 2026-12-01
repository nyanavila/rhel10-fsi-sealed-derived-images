#!/usr/bin/env bash
set -euo pipefail

SATELLITE_HOST="${SATELLITE_HOST:-satellite.bank.internal}"
ORG_PREFIX="${ORG_PREFIX:-fsi_bank-rhel10_bootc}"
IMAGE_TAG="${SATELLITE_HOST}/${ORG_PREFIX}-sealed-rhel10-base:1.0"

echo "=================================================================="
echo "  [TIER 1] Building Sealed Base OS Container: ${IMAGE_TAG}"
echo "=================================================================="

# Build the sealed base image from repo root
podman build -t "${IMAGE_TAG}" -f tier1-sealed-base/Containerfile.sealed-base .

echo -e "\n--> Sealed Base Image compiled successfully."
echo "--> Pushing to Red Hat Satellite registry (${SATELLITE_HOST})..."
podman push "${IMAGE_TAG}"

echo -e "\n--> Push complete. Promote via Satellite Content View for Lifecycle governance."
