set -eu
archive=/opt/dungekon-wiki/wiki-v1.17.2-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.17.2
printf '%s  %s\n' '893abc5d92c645351a76a801d78fc8e441ebf0bbdf1ccf7113cac15733bf1f8c' "$archive" | sha256sum -c -
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$release"
test "$(tar -tzf "$archive" | wc -l)" = 2
for file in planner.js planner.css; do
 tar -xOf "$archive" "$file" > "$release/public/$file.next"
 chmod 644 "$release/public/$file.next"
done
printf '%s  %s\n' '57a09e5b6c6366a107c6106b492a96edae785b42eab850e6846aa033d852aa63' "$release/public/planner.js.next" | sha256sum -c -
printf '%s  %s\n' 'b46e5e71dfa213644b9a29aa34f47394b4995768728bc917cfa705932be930ee' "$release/public/planner.css.next" | sha256sum -c -
/opt/nodejs/node-v22.24.0-linux-x64/bin/node --check < "$release/public/planner.js.next"
for file in planner.js planner.css; do mv "$release/public/$file.next" "$release/public/$file"; done
rm -f "$archive"
printf '%s\n' 'Readonly ascendancy visibility verified'
