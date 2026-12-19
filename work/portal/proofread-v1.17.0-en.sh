set -eu
archive=/opt/dungekon-wiki/wiki-v1.17.0-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.17.0
backup=/opt/dungekon-wiki/backups/20261213-v1.17.0
printf '%s  %s\n' 'ab14d9f72d1d29d6e2f84ee3088a7e811e1844ca766e3521193619f8e9ca552e' "$archive" | sha256sum -c -
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$release"
test "$(tar -tzf "$archive")" = en/data.js
cp "$release/public/en/data.js" "$backup/en-data-before-proofread.js"
tar -xOf "$archive" en/data.js > "$release/public/en/data.js.next"
printf '%s  %s\n' '352a581b46ea33bd37764edeada076c82cbc62b306c4c2c0e52b86e825ad6d1a' "$release/public/en/data.js.next" | sha256sum -c -
/opt/nodejs/node-v22.24.0-linux-x64/bin/node --check < "$release/public/en/data.js.next"
chmod 644 "$release/public/en/data.js.next"
mv "$release/public/en/data.js.next" "$release/public/en/data.js"
rm -f "$archive"
printf '%s\n' 'English capacity caveat corrected'
