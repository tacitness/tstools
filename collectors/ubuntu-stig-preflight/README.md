# Ubuntu STIG Preflight

- Slug: `ubuntu-stig-preflight`
- Version: `1.0.0`
- Status: `public-preview`
- Safety Level: Level 3: Logs or identity/auth data, strong redaction required.
- Package Format: tar.gz shell collector release

Collects Ubuntu STIG and CMMC readiness evidence for SSHD, PAM, auditd, sudo, sysctl, AppArmor, AIDE, chrony, and session-timeout review without applying remediation changes.

## Platforms

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04

## Collects

- Ubuntu release, kernel, package, service, and STIG baseline facts
- Sanitized SSHD, PAM, auditd, sudo, sysctl, AppArmor, AIDE, and chrony posture
- USG/SCC/STIG readiness inputs and dry-run evidence references where present
- Authentication transition and rollout-risk indicators needed for human remediation planning
- Collector manifest, checksums, normalized findings, and review-ready evidence inventory

## Does Not Collect

- Password hashes
- Private SSH keys
- Automatic remediation output
- Secrets from application stores or user home directories
- Hostnames, usernames, account names, internal endpoints, or policy principals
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

- Artifact URL: /downloads/collectors/ubuntu-stig-preflight/1.0.0/ubuntu-stig-preflight-1.0.0.tar.gz
- SHA-256: `b33ee1e39c77582dd854c87f647c38dcfc4840bf9d7eddc3b719e4a7078d71ad`
- Checksum URL: /downloads/collectors/ubuntu-stig-preflight/1.0.0/SHA256SUMS
- Release Notes: /downloads/collectors/ubuntu-stig-preflight/1.0.0/README.md
- Signature URL: /downloads/collectors/ubuntu-stig-preflight/1.0.0/SHA256SUMS.sig
- Signing Status: `checksum and detached release signature published`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow

- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/ubuntu-stig-preflight/1.0.0/ubuntu-stig-preflight-1.0.0.tar.gz`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/ubuntu-stig-preflight/1.0.0/SHA256SUMS`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/ubuntu-stig-preflight/1.0.0/SHA256SUMS.sig`
- Install: `sha256sum -c SHA256SUMS`
- Install: `tar -xzf ubuntu-stig-preflight-1.0.0.tar.gz`
- Install: `./ubuntu-stig-preflight/install.sh --prefix ./out/ubuntu-stig-preflight`

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
