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

## Execution Policy

- Local Collection Only: `true`
- Explicit Upload Step Required: `true`
- Remediation Permitted: `false`
- Privilege Profile: Read-only baseline diagnostics with best-effort elevated reads for system configuration files.

### Notes

- Collector does not change packages, services, auth settings, firewall state, or kernel parameters.
- Any upload or remediation action must be run as a separate operator-initiated step after local review.

## Bundle Metadata Fields

- bundle_schema_version
- collector_name
- collector_version
- created_at
- host_count
- platform
- contains_sensitive_data
- upload_safe_after_review
- customer_notes

## Raw Artifacts

- raw/os-release.txt
- raw/kernel-uname.txt
- raw/packages.txt
- raw/systemd-enabled-services.txt
- raw/systemd-running-services.txt
- raw/accounts/passwd.txt
- raw/accounts/group.txt
- raw/sshd/sshd_config.txt
- raw/pam/common-auth.txt
- raw/auditd/auditd.conf.txt
- raw/sysctl/sysctl-a.txt
- raw/network/ss-listening.txt
- raw/firewall/ufw-status.txt

## Normalized Outputs

- normalized/host-summary.json
- normalized/account-posture.json
- normalized/network-exposure.json
- normalized/hardening-signals.json

## Sensitivity Rules

- `raw/accounts/passwd.txt`: `internal`; contains_secrets=`false`; upload_requires_review=`true`; Usernames and service-account naming should be reviewed before upload.
- `raw/sshd/sshd_config.txt`: `restricted`; contains_secrets=`false`; upload_requires_review=`true`; Auth and network policy details are allowed for diagnostics but should be customer-reviewed.
- `raw/network/ss-listening.txt`: `restricted`; contains_secrets=`false`; upload_requires_review=`true`; Listening ports and bound addresses may expose internal topology.
- `normalized/*.json`: `reviewed-diagnostic`; contains_secrets=`false`; upload_requires_review=`false`; Normalized findings are intended to be safer upload candidates after bundle review.

## Sample Bundle

- Fixture Path: `tests/Fixtures/diagnostics/linux-baseline/sample-bundle`
- Description: Dry-run Linux baseline bundle fixture for schema and upload-flow validation.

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
