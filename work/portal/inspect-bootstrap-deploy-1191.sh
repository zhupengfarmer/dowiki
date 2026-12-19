set -eu
if [ -f /opt/dungekon-wiki/wiki-v1.19.1-upload.tar.gz ];then stat -c 'Upload bytes: %s' /opt/dungekon-wiki/wiki-v1.19.1-upload.tar.gz;fi
systemctl show dungekon-wiki -p WorkingDirectory -p ActiveState
printf 'NIC bytes: '
cat /sys/class/net/eth0/statistics/tx_bytes 2>/dev/null || true
