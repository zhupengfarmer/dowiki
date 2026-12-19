set -eu
stat -c "%s bytes uploaded" /opt/dungekon-wiki/wiki-v1.21.0-upload.tar.gz
systemctl show dungekon-wiki -p WorkingDirectory --value
