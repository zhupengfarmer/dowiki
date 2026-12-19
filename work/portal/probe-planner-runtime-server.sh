set -eu
curl -IL --max-time 20 -sS -o /dev/null -w 'official runtime HTTP %{http_code}; time %{time_total}\n' 'https://github.com/godotengine/godot-builds/releases/download/4.6.2-stable/Godot_v4.6.2-stable_linux.x86_64.zip' || true
