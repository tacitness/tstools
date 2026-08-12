# tstools

Public TacitSoft collector catalog, bundle specs, and release metadata.

This repository is generated from the production collector source of truth in `tacitsoft.dev` and is intended to be the public home for:

- Collector metadata
- Bundle specification documents
- Signing-key publication details
- Future release artifacts and checksums

Primary catalog:

- Website: https://tacitsoft.dev/diagnostics/collectors.json
- Repository: https://github.com/tacitness/tstools

## Initial Toolset

| Tool | Purpose | Example |
| --- | --- | --- |
| `ts-logparse` | Java stack trace aggregation | `ts-logparse --file app.log` |
| `ts-healthcheck` | HTTP/TCP/process health probes | `ts-healthcheck --service nginx --port 80 --endpoint /health` |
| `ts-backup-verify` | Backup age, checksum, and restore verification | `ts-backup-verify --path /var/backups/app.tar.gz` |
| `ts-disk-alert` | Filesystem threshold and growth alerts | `ts-disk-alert --path /var --threshold 85 --predict 7` |
| `ts-ssl-check` | TLS certificate expiry checks | `ts-ssl-check --domain tacitsoft.dev --warn 30 --crit 7` |
| `ts-container-audit` | Docker/Podman exposure checks | `ts-container-audit --json` |
| `ts-os-info` | Cross-distro operating system facts | `ts-os-info --format json` |

## Contact

- General: hello@tacitsoft.dev
- Security: security@tacitsoft.dev

## Collectors

| Collector | Version | Status | Package Format | Directory |
| --- | --- | --- | --- | --- |
| Kubernetes Resource Audit | 0.2.0 | public-preview | tar.gz release bundle | [collectors/k8s-resource-audit](collectors/k8s-resource-audit) |
| Linux Baseline | 0.1.0 | metadata-preview | shell collector bundle | [collectors/linux-baseline](collectors/linux-baseline) |
| Ubuntu STIG Preflight | 1.0.0 | public-preview | tar.gz shell collector release | [collectors/ubuntu-stig-preflight](collectors/ubuntu-stig-preflight) |
| CMMC Evidence Prep | 1.0.0 | public-preview | tar.gz shell collector release | [collectors/cmmc-evidence-prep](collectors/cmmc-evidence-prep) |
| Linux Crash RCA Preflight | 1.0.0 | public-preview | tar.gz local preflight release | [collectors/linux-crash-rca](collectors/linux-crash-rca) |

## Trust Model

- Public collector definitions should remain inspectable whenever possible.
- Public scripts should not upload data unless the operator explicitly invokes an upload step.
- Release metadata should include checksums and signature references before download links are promoted on the website.
- The v0.1 CLI set should remain Bash-first and automation-friendly.

## Tool Docs

- Usage expectations and validation notes: `docs/initial-toolset.md`
- Quick examples: `examples/README.md`
- Smoke checks: `tests/smoke.sh`

## Generation

Generated from the source repository with:

```bash
php scripts/generate_tstools_repo.php
```
