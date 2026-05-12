# Kubernetes Resource Audit

- Slug: `k8s-resource-audit`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 2: cluster configuration inventory
- Package Format: tacitdiag module

Collects Kubernetes resource, workload, namespace, and scheduling signals for a production-readiness diagnostic bundle.

## Platforms

- Kubernetes

## Collects

- Cluster and namespace resource inventory
- Workload requests, limits, replicas, and scheduling metadata
- Service, ingress, storage, and configuration references
- Diagnostic logs produced by the collector run

## Does Not Collect

- Kubernetes Secret values
- Container filesystem contents
- Live workload traffic

## Bundle Contents

- bundle.json
- manifest.json
- checksums.sha256
- collector.log
- raw/
- normalized/
- reports/
- redaction/
- signatures/

## Download Metadata

- Artifact URL: pending
- SHA-256: `pending-release-sha256`
- Signature URL: pending
- Signing Status: `placeholder-pending-signed-release`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
