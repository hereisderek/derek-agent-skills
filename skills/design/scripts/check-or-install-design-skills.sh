#!/usr/bin/env bash
# Check installed status of linked UI, A2UI, motion, and product-brief skills,
# or install selected optional skills on demand via `npx --yes skills add`.

set -euo pipefail

SKILLS_ROOT="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"

# Format: id|check_dir|category|description|npx_command
CATALOG=(
  "a2ui|a2ui|protocol|A2UI declarative agent UI protocol (a2ui-project/a2ui)|npx --yes skills add a2ui-project/a2ui -g --full-depth -s a2ui a2ui-migration -y"
  "taste-skill|design-taste-frontend|ui-core|Researched art directions & DOM inspector (Leonxlnx/taste-skill)|npx --yes skills add Leonxlnx/taste-skill -g -y"
  "unslop|unslop|ui-core|Anti-vibecode redline pass (heydamir/unslop)|npx --yes skills add heydamir/unslop -g -y --full-depth -s unslop"
  "antislop-ui|antislop-design|ui-core|Deterministic P0 slop filter & motion rules (Vanszs/AntiSlopUI)|npx --yes skills add Vanszs/AntiSlopUI -g -y --full-depth -s antislop-design"
  "impeccable|impeccable|ui-core|Design steering vocabulary & 62-rule audit (pbakaus/impeccable)|npx --yes skills add pbakaus/impeccable -g -y --full-depth -s impeccable"
  "make-interfaces-feel-better|make-interfaces-feel-better|ui-core|Concentric radii, optical alignment, shadows & hit areas (jakubkrehel)|npx --yes skills add jakubkrehel/make-interfaces-feel-better -g -y --full-depth -s make-interfaces-feel-better"
  "web-design-guidelines|web-design-guidelines|ui-core|Web interface accessibility & UX review (vercel-labs/agent-skills)|npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s web-design-guidelines"
  "emil-core|emil-design-eng|motion|Emil Kowalski UI craft, gestures & animation suite (emilkowalski/skills)|npx --yes skills add emilkowalski/skills -g -y --full-depth -s animate animation-performance animation-vocabulary break-ui choreograph emil-design-eng find-animation-opportunities fix-layout-shift gestures improve-animations learn-taste pick-ui-library remove-animations review-animations"
  "emil-mobile|mobile-native|suggested|Emil Kowalski mobile/native extras (mobile-native, apple-design, animate-expo)|npx --yes skills add emilkowalski/skills -g -y --full-depth -s mobile-native apple-design animate-expo"
  "motion-design|motion-design|motion|Timing, choreography & motion archetypes (lottiefiles/motion-design-skill)|npx --yes skills add lottiefiles/motion-design-skill -g -y --full-depth -s motion-design"
  "motionmaxxing|motionmaxxing|motion|Measured GSAP kinetic motion graphics (Tejashmakwana/motionmaxxing)|npx --yes skills add Tejashmakwana/motionmaxxing -g -y --full-depth -s motionmaxxing"
  "cinetic|cinetic|brief|Remotion 4 product launch & brief films (Leonxlnx/cinetic)|npx --yes skills add Leonxlnx/cinetic -g -y --full-depth -s cinetic"
  "vercel-suggested|writing-guidelines|suggested|Vercel View Transitions, Writing Guidelines & Composition Patterns|npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s vercel-react-view-transitions writing-guidelines composition-patterns"
  "anthropic-frontend|frontend-design|suggested|Optional Anthropic frontend-design lens (anthropics/skills)|npx --yes skills add anthropics/skills -g -y --skill frontend-design"
)

usage() {
  cat <<'EOF'
Usage:
  check-or-install-design-skills.sh [--check | list]
  check-or-install-design-skills.sh install <skill-id | core | motion | brief | suggested | all>

Checks ~/.agents/skills for installed skills or runs the matching `npx --yes skills add` command.
EOF
}

list_status() {
  printf "%-28s %-11s %-12s %s\n" "ID" "CATEGORY" "STATUS" "INSTALL COMMAND (IF MISSING)"
  printf "%-28s %-11s %-12s %s\n" "--" "--------" "------" "----------------------------"
  for row in "${CATALOG[@]}"; do
    IFS='|' read -r id check_dir category desc cmd <<< "$row"
    if [[ -d "$SKILLS_ROOT/$check_dir" || -L "$SKILLS_ROOT/$check_dir" ]]; then
      printf "%-28s %-11s %-12s %s\n" "$id" "$category" "installed" "$desc"
    else
      printf "%-28s %-11s %-12s %s\n" "$id" "$category" "missing" "$cmd"
    fi
  done
}

sync_symlinks() {
  local targets=(
    "$HOME/.gemini/config/skills"
    "$HOME/.gemini/skills"
    "$HOME/.claude/skills"
    "$HOME/.codex/skills"
  )
  shopt -s nullglob
  for skill_dir in "$SKILLS_ROOT"/*; do
    local name="${skill_dir##*/}"
    for dest in "${targets[@]}"; do
      if [[ -d "$dest" && ! -e "$dest/$name" ]]; then
        ln -s "$skill_dir" "$dest/$name"
      fi
    done
  done
  shopt -u nullglob
}

install_target() {
  local target="$1"
  local matched=0
  for row in "${CATALOG[@]}"; do
    IFS='|' read -r id check_dir category desc cmd <<< "$row"
    if [[ "$target" == "all" || "$target" == "$id" || "$target" == "$category" || ( "$target" == "core" && ( "$category" == "protocol" || "$category" == "ui-core" ) ) ]]; then
      matched=1
      printf "==> Installing %s (%s)\n    %s\n" "$id" "$desc" "$cmd"
      eval "$cmd"
    fi
  done
  if [[ "$matched" -eq 0 ]]; then
    printf "Unknown skill id or group: %s\n" "$target" >&2
    usage >&2
    exit 2
  fi
  sync_symlinks
}

case "${1:---check}" in
  --check|list)
    list_status
    ;;
  install)
    if [[ -z "${2:-}" ]]; then
      usage >&2
      exit 2
    fi
    install_target "$2"
    ;;
  -h|--help)
    usage
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac
