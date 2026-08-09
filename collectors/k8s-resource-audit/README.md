# Kubernetes Resource Audit

- Slug: `k8s-resource-audit`
- Version: `0.2.0`
- Status: `public-preview`
- Safety Level: Level 2: sensitive cluster configuration inventory; internal review required
- Package Format: tar.gz release bundle

Collects customer-confidential Kubernetes operations, optional usage samples, Pending-pod forensics, version-lifecycle, metadata-only security posture, and offline image supply-chain signals through the supported SaaS evaluator contract.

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
- Optional node and per-container usage samples from the metrics API
- Machine-readable capability coverage and advisor input index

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

## Execution Policy

- Local Collection Only: `true`
- Explicit Upload Step Required: `true`
- Remediation Permitted: `false`
- Privilege Profile: Not specified

### Notes

- The collector only reads through the selected kubectl context and never uploads a bundle.
- Missing metrics or permissions are recorded as unavailable capabilities instead of failing the inventory bundle.

## Bundle Metadata Fields

- bundle_schema_version
- bundle_contract_version
- collector_name
- collector_version
- created_at
- contains_sensitive_data
- handling_state
- upload_safe_after_review
- capabilities

## Sample Bundle

- Fixture Path: `../collectors/k8s-resource-audit/fixtures/rich`
- Description: Synthetic raw-contract bundle that exercises every evaluator capability.

## Download Metadata

- Artifact URL: /downloads/collectors/k8s-resource-audit/0.2.0/k8s-resource-audit-0.2.0.tar.gz
- SHA-256: `bf1cf65eac994d0caf9006ee8d2e4ffb7d327254e1d6b297347fde5323dbfa2e`
- Checksum URL: /downloads/collectors/k8s-resource-audit/0.2.0/SHA256SUMS
- Release Notes: /downloads/collectors/k8s-resource-audit/0.2.0/README.md
- Signature URL: pending
- Signing Status: `checksum-published unsigned public preview`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow

- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/k8s-resource-audit/0.2.0/k8s-resource-audit-0.2.0.tar.gz`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/k8s-resource-audit/0.2.0/SHA256SUMS`
- Install: `sha256sum -c SHA256SUMS`
- Install: `tar -xzf k8s-resource-audit-0.2.0.tar.gz`
- Install: `./k8s-resource-audit/install.sh --prefix ./out/k8s-resource-audit`
- Dry run: `./k8s-resource-audit/install.sh --dry-run --prefix ./out/k8s-resource-audit`
- Dry run: `./out/k8s-resource-audit/run-collector.sh --dry-run --output ./out/k8s-bundle`

## Bundle Expectations

- The bundle is created locally under the output path and is not uploaded automatically.
- bundle.json identifies collector, schema, and contract versions, cluster context, safety flags, and capability coverage.
- Raw inventory is customer-confidential: bundle.json sets contains_sensitive_data=true and handling_state=raw.
- upload_safe_after_review permits controlled internal upload only; it never makes raw content customer-shareable.
- redaction/coverage.json records raw, redacted, omitted, or not-collected status for every artifact class.
- bundle.json and redaction/coverage.json are included in the manifest and checksum chain.
- Files left under raw/ remain raw regardless of a conflicting coverage claim.
- raw/ contains sanitized Kubernetes metadata without Secret objects or values, environment values, arbitrary annotations, or live traffic capture.
- Reports identify checks unavailable because optional collector capabilities were missing.

## Source References

- docs/collectors/k8s-resource-audit-contract.md
- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
