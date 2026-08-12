# CMMC Evidence Prep

- Slug: `cmmc-evidence-prep`
- Version: `1.0.0`
- Status: `public-preview`
- Safety Level: Level 3: compliance evidence preparation
- Package Format: tar.gz shell collector release

Builds a control-family-oriented evidence-prep bundle for CMMC Level 2 readiness, audit artifact planning, and later control mapping.

## Platforms

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04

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

- Artifact URL: /downloads/collectors/cmmc-evidence-prep/1.0.0/cmmc-evidence-prep-1.0.0.tar.gz
- SHA-256: `39a1a084118f2018dd7617fdd629eeb2245d3cff3dea8e3b6684642a863fc008`
- Checksum URL: /downloads/collectors/cmmc-evidence-prep/1.0.0/SHA256SUMS
- Release Notes: /downloads/collectors/cmmc-evidence-prep/1.0.0/README.md
- Signature URL: /downloads/collectors/cmmc-evidence-prep/1.0.0/SHA256SUMS.sig
- Signing Status: `checksum and detached release signature published`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow

- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/cmmc-evidence-prep/1.0.0/cmmc-evidence-prep-1.0.0.tar.gz`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/cmmc-evidence-prep/1.0.0/SHA256SUMS`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/cmmc-evidence-prep/1.0.0/SHA256SUMS.sig`
- Install: `sha256sum -c SHA256SUMS`
- Install: `tar -xzf cmmc-evidence-prep-1.0.0.tar.gz`
- Install: `./cmmc-evidence-prep/install.sh --prefix ./out/cmmc-evidence-prep`

## Source References

- docs/strategies/cmmc-stig-diagnostics-saas-platform.md
- docs/strategies/tacitsoft-full-spectrum-strategy-map.md

## Generated Files

- `bundle-spec.yaml`
