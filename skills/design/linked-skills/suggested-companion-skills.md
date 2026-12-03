# Suggested Additional & Internal Companion Skills

Curated skills beyond the initial list that strengthen touch ergonomics, transitions, microcopy, and multi-platform A2UI execution. Suggest or load on demand only when relevant.

## 1. Internal `derek-agent-skills` Companions (Already Available Locally)

- **[`interaction-driven-animation`](../../interaction-driven-animation/SKILL.md)**:
  - Essential for touch-friendly UI: any drag, swipe, sheet, pull-to-refresh, or collapsing header tracks finger input 1:1 and settles from release velocity via a spring/fling without threshold snaps.
- **[`adaptive-ui-checklist`](../../adaptive-ui-checklist/SKILL.md)**:
  - Window size classes, foldable hinge safety, thumb-zone navigation placement, and dual-pane responsive layouts.
- **[`multi-agent-orchestration`](../../multi-agent-orchestration/SKILL.md)**:
  - Governs Manual vs. Automatic Mode discipline when running parallel Designer Subagent debates or parallel prototype builders.

## 2. Suggested External `npx` Skills

| Skill | Repo | `npx` Install Command | When to Suggest |
|---|---|---|---|
| `vercel-react-view-transitions` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/react-view-transitions) | `npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s vercel-react-view-transitions` | Shared-element morphing between single-page cards, sheets, and detail states in React / Next.js. |
| `writing-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/writing-guidelines) | `npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s writing-guidelines` | Ensuring button labels, empty states, onboarding, and product briefs read like a human writer rather than an LLM. |
| `composition-patterns` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/composition-patterns) | `npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s composition-patterns` | Designing clean compound component APIs for custom A2UI catalogs. |
| `adaptive`, `edge-to-edge`, `styles` | [android/skills](https://github.com/android/skills) | `npx --yes skills add android/skills -g --full-depth -y` | Targeting Android / Jetpack Compose A2UI surfaces with system-bar inset polish and unified component styles. |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills) | `npx --yes skills add anthropics/skills -g -y --skill frontend-design` | Extra typographic and layout exploration lens when generating 4–5 distinct vibe prototypes. |
