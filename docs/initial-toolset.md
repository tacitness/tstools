# tstools v0.1 Initial Toolset

This preview ships the seven roadmap tools as lightweight Bash-first CLIs.
They are designed for direct operator use first and automation second.

## `ts-logparse`

Expectation: summarize repeated Java stack traces from a log file or stdin and
surface the most common exception patterns first.

Examples:

```bash
ts-logparse --file app.log
cat app.log | ts-logparse --top 5 --json
```

Validation:

- Feed repeated exception blocks and verify duplicate counts collapse correctly.
- Confirm empty or non-Java input returns a clean zero-result response.

## `ts-healthcheck`

Expectation: combine process, TCP, and HTTP checks into one probe-friendly
command with stable exit codes.

Examples:

```bash
ts-healthcheck --service nginx --port 80 --endpoint /health
ts-healthcheck --host 10.0.0.12 --port 5432 --retries 3 --json
```

Validation:

- Run against a known-good local service and a closed port.
- Verify JSON output is suitable for `jq` or alerting glue.

## `ts-backup-verify`

Expectation: fail backups that are missing, stale, checksum-invalid, or unable
to pass a simple restore command.

Examples:

```bash
ts-backup-verify --path /var/backups/app.tar.gz --max-age-hours 12
ts-backup-verify --path /var/backups \
  --checksum-file /var/backups/SHA256SUMS \
  --test-restore-command 'tar -tf "$BACKUP_FILE" >/dev/null'
```

Validation:

- Test a fresh backup, a stale backup, and a checksum mismatch.
- Use a harmless restore command that exercises archive readability.

## `ts-disk-alert`

Expectation: alert on current filesystem pressure and optionally forecast
exhaustion from cached growth history.

Examples:

```bash
ts-disk-alert --threshold 85
ts-disk-alert --path /var --threshold 80 --predict 7 --json
```

Validation:

- Run twice with a stable `--history-file` to confirm prediction state updates.
- Verify threshold behavior on a busy filesystem path.

## `ts-ssl-check`

Expectation: report certificate expiry in a Nagios-friendly way for one or more
domains.

Examples:

```bash
ts-ssl-check --domain tacitsoft.dev --warn 30 --crit 7
ts-ssl-check --domain tacitsoft.dev --domain example.com --json
```

Validation:

- Confirm OK, warning, and critical exits with adjusted thresholds.
- Verify DNS or handshake failure returns a critical state.

## `ts-container-audit`

Expectation: flag obvious container exposure risks without pulling in an
external scanner.

Examples:

```bash
ts-container-audit
ts-container-audit --runtime podman --all --json
```

Validation:

- Run against a host with at least one published-port container.
- Confirm root user, privileged mode, and host networking are reported.

## `ts-os-info`

Expectation: provide a stable cross-distro fact source for shell automation.

Examples:

```bash
ts-os-info
ts-os-info --format json
ts-os-info --field package_manager
```

Validation:

- Run on at least one Debian-family and one RHEL-family host.
- Verify package manager and init system detection against the host reality.
