#!/usr/bin/env bash
# Mechanical validator for obsidian-agent-harness vault and optional target code repo.
# Usage:
#   ./scripts/validate_harness.sh
#   ./scripts/validate_harness.sh --code-repo ../my-service-server

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CODE_REPO=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --vault-root) VAULT_ROOT="$(cd "$2" && pwd)"; shift 2 ;;
    --code-repo)  CODE_REPO="$2"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done

FAILURES=()
add_fail() { FAILURES+=("$1"); }

MD_FILES=()
while IFS= read -r -d '' f; do
  MD_FILES+=("$f")
done < <(find "$VAULT_ROOT" -type f -name '*.md' -not -path '*/.git/*' -not -path '*/.trash/*' -print0)

# 1 & 2. Naming, 50-line cap, frontmatter, secrets, and broken relative links
for f in "${MD_FILES[@]}"; do
  rel="${f#"$VAULT_ROOT"/}"
  base="$(basename "$f")"

  if [[ "$base" == "activeContext.md" ]]; then
    add_fail "[NAMING] Legacy camelCase file found: $rel (rename to active_context.md)"
  fi

  if [[ "$base" == "active_context.md" ]]; then
    lines="$(wc -l < "$f" | tr -d ' ')"
    if (( lines > 50 )); then
      add_fail "[HANDOFF] $rel exceeds 50-line cap ($lines lines)"
    fi
  fi

  if [[ "$base" != "AGENTS.md" && "$base" != "README.md" && "$base" != "README.en.md" ]]; then
    if [[ ! "$base" =~ ^[a-z0-9_]+\.md$ ]]; then
      add_fail "[NAMING] Non-snake_case filename: $rel"
    fi
  fi

  if [[ ! "$base" =~ ^README(\.[a-z]{2})?\.md$ ]]; then
    first_line="$(head -n 1 "$f" | tr -d '\r')"
    if [[ "$first_line" != "---" ]]; then
      add_fail "[FRONTMATTER] Missing YAML frontmatter block in $rel"
    else
      fm="$(awk 'NR==1{next} /^---/{exit} {print}' "$f")"
      grep -qE '^description:[[:space:]]*[^[:space:]]+' <<< "$fm" || add_fail "[FRONTMATTER] Missing 'description' in $rel"
      grep -qE '^layer:[[:space:]]*[^[:space:]]+' <<< "$fm"       || add_fail "[FRONTMATTER] Missing 'layer' in $rel"
    fi
  fi

  if grep -qE '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|sk-[A-Za-z0-9_-]{20,}|-----BEGIN (RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----|eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,})' "$f"; then
    add_fail "[SECRET] Potential secret/token leaked in $rel (mask with <REDACTED>)"
  fi

  # Relative markdown link check outside fenced code blocks
  fdir="$(dirname "$f")"
  while IFS= read -r target; do
    [[ -z "$target" ]] && continue
    [[ "$target" =~ ^(https?://|mailto:|#) ]] && continue
    tpath="${target%%#*}"
    [[ -z "$tpath" ]] && continue
    if [[ ! -e "$fdir/$tpath" ]]; then
      add_fail "[LINK] Broken relative link in $rel -> $target"
    fi
  done < <(awk '
    /^```/ { in_code = !in_code; next }
    !in_code {
      gsub(/`[^`]*`/, "")
      line = $0
      while (match(line, /\[[^\]]*\]\([^)]+\)/)) {
        seg = substr(line, RSTART, RLENGTH)
        sub(/^\[[^\]]*\]\(/, "", seg)
        sub(/\)$/, "", seg)
        print seg
        line = substr(line, RSTART + RLENGTH)
      }
    }
  ' "$f")
done

# 3. Optional target code repository diff validation
if [[ -n "$CODE_REPO" ]]; then
  if [[ ! -d "$CODE_REPO" ]]; then
    add_fail "[CODEREPO] Path not found: $CODE_REPO"
  else
    while IFS= read -r line; do
      if grep -qE '(\.skip[[:space:]]*\(|\bxit[[:space:]]*\(|\bxdescribe[[:space:]]*\(|@Disabled|@Ignore)' <<< "$line"; then
        add_fail "[CHEATING] Test skip/disable pattern added in code diff: $line"
      fi
      if grep -qE 'catch[[:space:]]*\([^)]*\)[[:space:]]*\{[[:space:]]*\}' <<< "$line"; then
        add_fail "[HYGIENE] Empty catch block added in code diff: $line"
      fi
    done < <(git -C "$CODE_REPO" diff --unified=0 HEAD 2>/dev/null | grep -E '^\+[^+]' || true)

    while IFS= read -r cf; do
      [[ -z "$cf" ]] && continue
      [[ "$cf" =~ (test|spec|__tests__|migrations|\.md$|\.json$|\.lock$|\.sql$|\.d\.ts$) ]] && continue
      if [[ -f "$CODE_REPO/$cf" ]]; then
        cf_lines="$(wc -l < "$CODE_REPO/$cf" | tr -d ' ')"
        if (( cf_lines > 300 )); then
          add_fail "[HYGIENE] Modified source file exceeds 300-line cap: $cf ($cf_lines lines)"
        fi
      fi
    done < <(git -C "$CODE_REPO" diff --name-only --diff-filter=AM HEAD 2>/dev/null || true)
  fi
fi

echo "=== obsidian-agent-harness validation ==="
echo "Checked ${#MD_FILES[@]} markdown files in $VAULT_ROOT"
if (( ${#FAILURES[@]} > 0 )); then
  echo ""
  echo "FAILURES (${#FAILURES[@]}):"
  for msg in "${FAILURES[@]}"; do
    echo "  - $msg"
  done
  exit 1
fi

echo "RESULT: PASS (0 failures)"
exit 0
