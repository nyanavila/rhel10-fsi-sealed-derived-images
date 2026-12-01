#!/usr/bin/env bash
set -euo pipefail

IMAGE_TAG="internal-registry.bank.local/fsi/sealed-rhel10-base:1.0"

echo "=================================================================="
echo "  [TIER 1] Building Sealed Base OS Container: ${IMAGE_TAG}"
echo "=================================================================="

# Build the sealed base image
podman build -t "${IMAGE_TAG}" -f tier1-sealed-base/Containerfile.sealed-base .

echo -e "\n--> Sealed Base Image compiled successfully."
echo "--> Ready to push and sign in internal enterprise registry:"
echo "    podman push ${IMAGE_TAG}"
