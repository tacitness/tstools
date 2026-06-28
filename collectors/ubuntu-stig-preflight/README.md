# Ubuntu STIG Preflight

- Slug: `ubuntu-stig-preflight`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 3: Logs or identity/auth data, strong redaction required.
- Package Format: shell collector bundle

Collects Ubuntu STIG and CMMC readiness evidence for SSHD, PAM, auditd, sudo, sysctl, AppArmor, AIDE, chrony, and session-timeout review without applying remediation changes.

## Platforms

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04

## Collects

- Ubuntu release, kernel, package, service, and STIG baseline facts
- SSHD, PAM, auditd, sudo, sysctl, AppArmor, AIDE, chrony, and session-timeout state
- USG/SCC/STIG readiness inputs and dry-run evidence references where present
- Authentication transition and rollout-risk indicators needed for human remediation planning
- Collector manifest, checksums, normalized findings, and review-ready evidence inventory

## Does Not Collect

- Password hashes
- Private SSH keys
- Automatic remediation output
- Secrets from application stores or user home directories
- Assessment submissions to STIGViewer, eMASS, or third-party portals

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
- Checksum URL: pending
- Release Notes: pending
- Signature URL: pending
- Signing Status: `placeholder-pending-signed-release`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow


## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
