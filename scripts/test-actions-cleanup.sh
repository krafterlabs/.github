#!/usr/bin/env bash
# Runs actions-cleanup.sh against a fake gh: oldest go first, only past the limit.
set -euo pipefail
dir=$(cd "$(dirname "$0")" && pwd); tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cat >"$tmp/gh" <<'GH'
#!/usr/bin/env bash
case "$*" in
  *DELETE*) echo "$4" >>"$LOG" ;;
  *orgs/*) echo "secret-app true" ;;
  *caches*) printf '2026-01-02\t2097152\tc/new\n2026-01-01\t2097152\tc/old\n' ;;
  *artifacts*) printf '2026-01-01\t1048576\ta/only\n' ;;
esac
GH
chmod +x "$tmp/gh"
out=$(LOG="$tmp/log" PATH="$tmp:$PATH" CACHE_LIMIT_MB=3 ARTIFACT_LIMIT_MB=1 bash "$dir/actions-cleanup.sh" 2>&1)
[ "$(cat "$tmp/log")" = c/old ] || { echo "FAIL: deleted: $(cat "$tmp/log")"; exit 1; }
case $out in *secret-app*) echo "FAIL: repository name printed"; exit 1 ;; esac
echo "ok: actions cleanup"
