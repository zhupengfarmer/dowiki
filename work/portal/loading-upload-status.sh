set -eu
stat -c 'uploadedBytes=%s modified=%y' /opt/dungekon-wiki/wiki-v1.17.5-upload.tar.gz
systemctl show dungekon-wiki -p WorkingDirectory -p ActiveState
uptime
