# Kubernetes Resource Audit

- Slug: `k8s-resource-audit`
- Version: `0.1.0`
- Status: `public-preview`
- Safety Level: Level 2: cluster configuration inventory
- Package Format: tar.gz release bundle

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

- Artifact URL: /downloads/collectors/k8s-resource-audit/0.1.0/k8s-resource-audit-0.1.0.tar.gz
- SHA-256: `6aae3d2a31cab74e477e645267144379d80bb6677e37803d308ea28356ddc881`
- Checksum URL: /downloads/collectors/k8s-resource-audit/0.1.0/SHA256SUMS
- Release Notes: /downloads/collectors/k8s-resource-audit/0.1.0/README.md
- Signature URL: pending
- Signing Status: `checksum-published unsigned public preview`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow

- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/k8s-resource-audit/0.1.0/k8s-resource-audit-0.1.0.tar.gz`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/k8s-resource-audit/0.1.0/SHA256SUMS`
- Install: `sha256sum -c SHA256SUMS`
- Install: `tar -xzf k8s-resource-audit-0.1.0.tar.gz`
- Install: `./k8s-resource-audit/install.sh --prefix ./out/k8s-resource-audit`
- Dry run: `./k8s-resource-audit/install.sh --dry-run --prefix ./out/k8s-resource-audit`
- Dry run: `./out/k8s-resource-audit/run-collector.sh --dry-run --output ./out/k8s-bundle`

## Bundle Expectations

- The bundle is created locally under the output path and is not uploaded automatically.
- bundle.json identifies the collector version, schema version, cluster context, and safety flags.
- manifest.json and checksums.sha256 let the operator verify the bundle contents before upload.
- raw/ contains Kubernetes inventory output without Secret objects or live traffic capture.

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
