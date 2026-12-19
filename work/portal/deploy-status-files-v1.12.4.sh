set -eu
find /opt/dungekon-wiki/releases/v1.12.4 -maxdepth 2 -type f | head -10
printf 'release_bytes='; du -sb /opt/dungekon-wiki/releases/v1.12.4 | cut -f1
printf 'backup_files='; find /opt/dungekon-wiki/backups/20261212-v1.12.4 -maxdepth 1 -type f -printf '%f ' ; printf '\n'