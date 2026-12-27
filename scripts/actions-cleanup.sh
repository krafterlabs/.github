#!/usr/bin/env bash
# Deletes the oldest Actions caches and artifacts once a size limit is passed.
# This repository is public, so nothing printed may name a repository.
set -euo pipefail
ORG=${ORG:-krafterlabs}
CACHE_LIMIT_MB=${CACHE_LIMIT_MB:-5000}     # per repository; GitHub's own cap is 10 GB
ARTIFACT_LIMIT_MB=${ARTIFACT_LIMIT_MB:-400} # all private repositories together
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
failed=0

# trim LIMIT_MB FILE: FILE holds "date<TAB>bytes<TAB>api-path". Oldest go first.
trim() {
  local limit=$(($1 * 1048576)) total deleted=0 _ size path
  total=$(awk -F'\t' '{s += $2} END {printf "%.0f", s}' "$2")
  while IFS=$'\t' read -r _ size path; do
    [ "$total" -gt "$limit" ] || break
    if gh api -X DELETE "$path" >/dev/null 2>&1; then
      total=$((total - size)); deleted=$((deleted + 1))
    else
      failed=1
    fi
  done < <(sort "$2")
  [ "$deleted" = 0 ] || echo "deleted $deleted, now $((total / 1048576)) MB"
}

list() { gh api --paginate "$1" --jq "$2" 2>/dev/null || { echo "a list request failed; check the token" >&2; exit 1; }; }

repos=$(list "orgs/$ORG/repos?per_page=100" '.[] | "\(.name) \(.private)"')
: >"$tmp/artifacts"
while read -r repo private; do
  base="repos/$ORG/$repo/actions"
  list "$base/caches?per_page=100" ".actions_caches[] | [.last_accessed_at, .size_in_bytes, \"$base/caches/\\(.id)\"] | @tsv" >"$tmp/caches"
  trim "$CACHE_LIMIT_MB" "$tmp/caches"
  [ "$private" = true ] || continue # public artifacts are not billed
  # state-recovery-* holds the only copy of a failed Terraform state write: never delete it.
  list "$base/artifacts?per_page=100" ".artifacts[] | select((.expired | not) and (.name | startswith(\"state-recovery-\") | not)) | [.created_at, .size_in_bytes, \"$base/artifacts/\\(.id)\"] | @tsv" >>"$tmp/artifacts"
done <<<"$repos"
trim "$ARTIFACT_LIMIT_MB" "$tmp/artifacts"
[ "$failed" = 0 ] || { echo "some deletes failed" >&2; exit 1; }
echo "done"
