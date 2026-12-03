#!/usr/bin/env bash
# On-demand helper for VoltAgent/awesome-design-md.
# Lists available brand design systems or fetches a single brand's DESIGN.md without bloating global skills.

set -euo pipefail

REPO="VoltAgent/awesome-design-md"

usage() {
  cat <<'EOF'
Usage:
  fetch-brand-design-md.sh list [filter]
  fetch-brand-design-md.sh fetch <brand-slug> [output-path]

Examples:
  fetch-brand-design-md.sh list
  fetch-brand-design-md.sh list linear
  fetch-brand-design-md.sh fetch linear ./DESIGN.reference.md
EOF
}

cmd="${1:-}"
case "$cmd" in
  list)
    filter="${2:-}"
    if command -v gh >/dev/null 2>&1; then
      brands="$(gh api "repos/$REPO/contents/design-md" --jq '.[].name')"
    else
      brands="$(curl -fsSL "https://api.github.com/repos/$REPO/contents/design-md" | python3 -c 'import json,sys; print("\n".join(x["name"] for x in json.load(sys.stdin)))')"
    fi
    if [[ -n "$filter" ]]; then
      printf '%s\n' "$brands" | grep -i "$filter" || true
    else
      printf '%s\n' "$brands"
    fi
    ;;
  fetch)
    slug="${2:-}"
    if [[ -z "$slug" ]]; then
      usage >&2
      exit 2
    fi
    out="${3:-./${slug}.DESIGN.md}"
    url="https://raw.githubusercontent.com/$REPO/main/design-md/$slug/DESIGN.md"
    curl -fsSL "$url" -o "$out"
    printf "Saved %s -> %s\n" "$url" "$out"
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac
