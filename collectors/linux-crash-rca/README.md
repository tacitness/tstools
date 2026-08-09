# Linux Crash RCA Preflight

- Slug: `linux-crash-rca`
- Version: `1.0.0`
- Status: `public-preview`
- Safety Level: Level 4: crash memory and customer-provided evidence; private manual review only
- Package Format: tar.gz local preflight release

Inventories and validates operator-selected Linux vmcore or user-space core evidence locally, without executing artifacts or uploading data.

## Platforms

- Linux kernel vmcore
- Linux user-space ELF core

## Collects

- Exactly one operator-selected kernel vmcore or user-space ELF core
- Exact build ID, release, architecture, endianness, configuration, and module identity metadata
- Optional symbols, debug info, logs, platform/hardware, container, source-map, and reproduction evidence
- Local preflight report, capability matrix, manifest, checksums, sensitivity coverage, consent, and retention declarations

## Does Not Collect

- Files not explicitly listed in the local inventory descriptor
- Kubernetes Secret objects or any live-cluster data
- Cloud metadata, remote URLs, or automatic uploads
- Executed cores, binaries, modules, symbols, or reproduction inputs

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
- Privilege Profile: Reads only operator-selected regular files; rejects links, devices, and unsafe paths.

### Notes

- Dry run validates the closed inventory without reading evidence or creating output.
- Private-analysis consent is recorded only by a separate explicit collector invocation.
- The preflight and worker parse bounded ELF headers and notes without subprocesses.

## Raw Artifacts

- raw/core/vmcore or raw/core/user.core
- raw/debug/
- raw/kernel/
- raw/logs/
- raw/context/
- raw/reproduction/

## Normalized Outputs

- reports/preflight.json
- reports/capabilities.json
- redaction/coverage.json

## Sample Bundle

- Fixture Path: `tests/Fixtures/diagnostics/linux-crash-rca/v1`
- Description: CC0 synthetic valid, degraded, mismatched, corrupt, malicious, and redacted conformance archives.

## Download Metadata

- Artifact URL: /downloads/collectors/linux-crash-rca/1.0.0/linux-crash-rca-1.0.0.tar.gz
- SHA-256: `ebe9c6e7da776f048246411482abab94f5a0b5e6c70108c30273a9f0c3bb3fa7`
- Checksum URL: /downloads/collectors/linux-crash-rca/1.0.0/SHA256SUMS
- Release Notes: /downloads/collectors/linux-crash-rca/1.0.0/README.md
- Signature URL: pending
- Signing Status: `checksum-published unsigned public preview`
- Public Key Reference: https://github.com/tacitness/tstools/tree/main/signing

## Release Flow

- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/linux-crash-rca/1.0.0/linux-crash-rca-1.0.0.tar.gz`
- Install: `curl -fsSLO https://tacitsoft.dev/downloads/collectors/linux-crash-rca/1.0.0/SHA256SUMS`
- Install: `sha256sum -c SHA256SUMS`
- Install: `tar -xzf linux-crash-rca-1.0.0.tar.gz`
- Install: `./linux-crash-rca/install.sh --prefix ./out/linux-crash-rca`
- Dry run: `./linux-crash-rca/install.sh --dry-run --prefix ./out/linux-crash-rca`
- Dry run: `./linux-crash-rca/run-collector.sh --inventory ./linux-crash-rca/example-inventory.json --source-root ./local-case --output ./out/crash-review --dry-run`

## Bundle Expectations

- The collector writes a local review directory and has no upload, cloud, network, or Kubernetes behavior.
- Kernel vmcore and user-space core are distinct closed artifact classes and cannot be inferred from one another.
- Every manifested file is relative, classified, bounded, exactly sized, and SHA-256 checksummed.
- Identity mismatches block affected capabilities; missing evidence never upgrades confidence.
- Core memory remains Level 4 secret evidence and customer_shareable=false after review.

## Source References

- collectors/linux-crash-rca/1.0.0/bundle-spec.yaml
- docs/collectors/linux-crash-rca-v1.md
- docs/issues/CUSTOM-BUNDLES-BUNDLESPEC.md

## Generated Files

- `bundle-spec.yaml`
