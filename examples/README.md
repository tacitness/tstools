# Examples

```bash
ts-os-info --format json
ts-healthcheck --service nginx --port 80 --endpoint /health
ts-backup-verify --path /var/backups/app.tar.gz --max-age-hours 24
ts-disk-alert --path /var --threshold 85 --predict 7
ts-ssl-check --domain tacitsoft.dev --warn 30 --crit 7
ts-container-audit --json
ts-logparse --file tests/fixtures/sample-java.log --top 3
```
