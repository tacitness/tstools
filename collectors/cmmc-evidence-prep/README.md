# CMMC Evidence Prep

- Slug: `cmmc-evidence-prep`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 3: compliance evidence preparation
- Package Format: shell collector bundle

Builds a control-family-oriented evidence-prep bundle for CMMC Level 2 readiness, audit artifact planning, and later control mapping.

## Platforms

- Linux
- CMMC Level 2 evidence workflows

## Collects

- Control-family evidence inputs for access control, audit logging, configuration management, identification/authentication, incident response, maintenance, media protection, personnel security, physical protection, risk assessment, security assessment, situational awareness, system communications protection, and system/information integrity
- Policy, procedure, configuration, and audit-readiness file references
- Evidence ownership, system boundary, and POA&M preparation metadata
- Bundle manifest, checksums, and collector logs

## Does Not Collect

- Full policy repositories by default
- Customer proprietary evidence unless explicitly added
- Assessment submissions to third-party systems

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
