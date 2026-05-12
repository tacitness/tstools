# Ubuntu STIG Preflight

- Slug: `ubuntu-stig-preflight`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 3: STIG readiness evidence preview
- Package Format: shell collector bundle

Prepares Ubuntu systems for STIG and CMMC readiness review without applying remediation changes.

## Platforms

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04

## Collects

- Ubuntu release, package, service, and kernel configuration facts
- USG/SCC/STIG readiness inputs where present
- Authentication, endpoint agent, and rollout-risk indicators
- Evidence checklist inputs for review tooling

## Does Not Collect

- Password hashes
- Private SSH keys
- Automatic remediation output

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
