R=${CHECK1810_ROOT:-}
[ ! -e check1810.txt ] || { cat check1810.txt; exit 0; }
counters() {
  for f in /proc/vmstat /sys/fs/cgroup/memory.events /sys/fs/cgroup/memory/memory.oom_control; do
    v=$(awk '$1 == "oom_kill" { print $2 }' "$R$f" 2>/dev/null)
    echo "kill $1 $f ${v:--}"
  done
  for f in /sys/fs/cgroup/memory.peak /sys/fs/cgroup/memory/memory.max_usage_in_bytes; do
    v=$(cat "$R$f" 2>/dev/null)
    echo "peak $1 $f ${v:--}"
  done
}
{
  counters before
  # The highest OOM score, so that the kernel takes this child and not the agent.
  (echo 1000 >/proc/self/oom_score_adj; exec ${CHECK1810_HOG:-timeout 120 tail /dev/zero}) >/dev/null 2>&1
  echo "child $?"
  counters after
} >check1810.tmp
mv check1810.tmp check1810.txt
cat check1810.txt
