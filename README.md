# RHEL 10 Image Mode: Sealed & Derived Images for FSI (Red Hat Satellite)

This repository implements an enterprise division of responsibility for Financial Services Industry (FSI) operating systems using RHEL 10 Image Mode (`bootc`) and Red Hat Satellite's container registry.

## Governance Architecture
1. **Tier 1 (`tier1-sealed-base`)**: Owned by SecOps. Enforces FIPS 140-3, PCI-DSS build-time OpenSCAP hardening, and an immutable root filesystem.
2. **Tier 2 (`tier2-derived-payment-app`)**: Owned by AppDev teams. Inherits the signed sealed base image from Satellite, compiles banking binaries via multi-stage builds, and orchestrates container microservices via Podman Quadlets.
3. **CI/CD (`.github/workflows/build-scan-sign-bootc.yml`)**: Runs on self-hosted RHEL 9 runners to build, Trivy-scan, Cosign-sign, and push images to Satellite.

## Local Build & Push Workflow (RHEL 9 Workstation)
```bash
# 1. Trust Satellite CA & log in to registries
sudo curl -k [https://satellite.bank.internal/pub/katello-server-ca.crt](https://satellite.bank.internal/pub/katello-server-ca.crt) \
  -o /etc/pki/ca-trust/source/anchors/katello-server-ca.crt
sudo update-ca-trust

podman login registry.redhat.io
podman login satellite.bank.internal

# 2. SecOps builds and pushes the sealed base to Satellite
./tier1-sealed-base/scripts/build-sealed-base.sh

# 3. App team builds and pushes derived workload image to Satellite
./tier2-derived-payment-app/scripts/build-derived-app.sh

# 4. Production RHEL 10 node switches atomically
sudo bootc switch satellite.bank.internal/fsi_bank-rhel10_bootc-payment-node:v2.4.0
sudo systemctl reboot
