# Linux Baseline

- Slug: `linux-baseline`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 3: host configuration and hardening signals
- Package Format: shell collector bundle

Collects Linux host baseline facts used to assess hardening posture before deeper compliance mapping.

## Platforms

- Ubuntu
- Debian-family Linux
- RHEL-family Linux

## Collects

- OS release, kernel, package, service, and account posture metadata
- Filesystem, mount, network listener, and firewall summaries
- Selected security configuration files and normalized findings
- Collector log, manifest, and checksums

## Does Not Collect

- Private keys or credential stores
- User home directory contents
- Application databases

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
