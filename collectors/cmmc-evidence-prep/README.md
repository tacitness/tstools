# CMMC Evidence Prep

- Slug: `cmmc-evidence-prep`
- Version: `0.1.0`
- Status: `metadata-preview`
- Safety Level: Level 3: compliance evidence preparation
- Package Format: shell collector bundle

Builds a reviewable evidence-prep bundle for CMMC readiness, control-impact mapping, and documentation planning.

## Platforms

- Linux
- CMMC Level 2 evidence workflows

## Collects

- Host and control-mapping evidence inputs
- Policy, configuration, and audit-readiness file references
- POA&M and evidence checklist preparation metadata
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
- Signature URL: pending
- Signing Status: `placeholder-pending-signed-release`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
