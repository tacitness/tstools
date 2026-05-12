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

## Contact

- General: hello@tacitsoft.dev
- Security: security@tacitsoft.dev

## Collectors

| Collector | Version | Status | Package Format | Directory |
| --- | --- | --- | --- | --- |
| Kubernetes Resource Audit | 0.1.0 | metadata-preview | tacitdiag module | [collectors/k8s-resource-audit](collectors/k8s-resource-audit) |
| Linux Baseline | 0.1.0 | metadata-preview | shell collector bundle | [collectors/linux-baseline](collectors/linux-baseline) |
| Ubuntu STIG Preflight | 0.1.0 | metadata-preview | shell collector bundle | [collectors/ubuntu-stig-preflight](collectors/ubuntu-stig-preflight) |
| CMMC Evidence Prep | 0.1.0 | metadata-preview | shell collector bundle | [collectors/cmmc-evidence-prep](collectors/cmmc-evidence-prep) |

## Trust Model

- Public collector definitions should remain inspectable whenever possible.
- Public scripts should not upload data unless the operator explicitly invokes an upload step.
- Release metadata should include checksums and signature references before download links are promoted on the website.

## Generation

Generated from the source repository with:

```bash
php scripts/generate_tstools_repo.php
```
