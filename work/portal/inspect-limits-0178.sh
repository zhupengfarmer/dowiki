set -eu
stat -fc %T /sys/fs/cgroup
systemd --version | head -1
cat /proc/sys/vm/swappiness
cat /sys/fs/cgroup/memory/memory.memsw.limit_in_bytes 2>/dev/null || true
