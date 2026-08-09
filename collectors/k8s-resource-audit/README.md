# Kubernetes Resource Audit

- Slug: `k8s-resource-audit`
- Version: `0.1.0`
- Status: `public-preview`
- Safety Level: Level 2: sensitive cluster configuration inventory; internal review required
- Package Format: tar.gz release bundle

Collects customer-confidential Kubernetes operations, Pending-pod forensics, version-lifecycle, metadata-only security posture, and offline image supply-chain signals for a production-readiness diagnostic bundle.

## Platforms

- Kubernetes

## Collects

- Cluster and namespace resource inventory
- Exact Kubernetes, k3s, runtime, node OS, kernel, and kubelet versions
- Warning events, best-effort k3s certificate status, and filtered security-relevant kubelet warnings
- Workload requests, limits, replicas, and scheduling metadata
- PodScheduled conditions, container waiting states, and namespace events
- PVC, PV, StorageClass, service, ingress, and configuration references
- Deployment, StatefulSet, DaemonSet, Job, and ReplicaSet owner chains
- Privileged execution, host access, container security context, and service-account metadata
- Pod Security Admission, NetworkPolicy, RBAC, service exposure, and ingress TLS metadata
- Pod and controller image references, resolved digests, and pull failures
- Optional normalized local Syft, Grype, Trivy, and version results
- Service, ingress, storage, and configuration references
- Diagnostic logs produced by the collector run

## Does Not Collect

- Kubernetes Secret objects or values
- Certificate private keys or certificate contents
- Unfiltered node or workload journals
- Workload environment values or arbitrary annotations
- Registry credentials, Docker authentication configuration, or raw scan artifacts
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

## Sample Bundle

- Fixture Path: `tests/Fixtures/diagnostics/k8s-resource-audit/sample-share-safe-bundle`
- Description: Pseudonymous share-safe fixture with no raw customer identifiers.

## Download Metadata

- Artifact URL: /downloads/collectors/k8s-resource-audit/0.1.0/k8s-resource-audit-0.1.0.tar.gz
- SHA-256: `6f7c740b64d3ff16b9581c64e75f615ed725c523f678de3efb3497549fa8a324`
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
- Raw inventory is customer-confidential: bundle.json sets contains_sensitive_data=true and handling_state=raw.
- upload_safe_after_review permits controlled internal upload only; it never makes raw content customer-shareable.
- redaction/coverage.json records raw, redacted, omitted, or not-collected status for every artifact class.
- bundle.json and redaction/coverage.json are included in the manifest and checksum chain.
- Files left under raw/ remain raw regardless of a conflicting coverage claim.
- raw/ contains sanitized Kubernetes metadata without Secret objects or values, environment values, arbitrary annotations, or live traffic capture.

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
