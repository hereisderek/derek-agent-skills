# Linked Design, Motion & Product-Brief Skills

On-demand skill directory for [`skills/design/SKILL.md`](../SKILL.md) and [`skills/design/product-design-studio/SKILL.md`](../product-design-studio/SKILL.md).

## Loading Rule

- **Do not read every skill into context.** Pick only the 1–3 skills needed for the active stage.
- If a skill's `SKILL.md` is present in `~/.agents/skills/<install-name>/SKILL.md`, load it on demand or ask the user if they want it loaded.
- If it is missing, suggest installing it with the `npx` command in the table below (or run `../scripts/check-or-install-design-skills.sh install <id>`).

---

## 1. Agent UI Protocol

| Skill Card | Upstream Repo | Installed Skill Name(s) | Optional `npx` Install Command | When to Load / Suggest |
|---|---|---|---|---|
| [`a2ui.md`](a2ui.md) | [a2ui-project/a2ui](https://github.com/a2ui-project/a2ui) | `a2ui`, `a2ui-migration` | `npx --yes skills add a2ui-project/a2ui -g --full-depth -s a2ui a2ui-migration -y` | Designing or building declarative agent-driven surfaces rendered with native trusted components (React, Lit, Angular, Flutter, SwiftUI, Jetpack Compose). |

---

## 2. Core UI, Anti-Slop & Brand Direction Skills

| Skill Card | Upstream Repo / Site | Installed Skill Name(s) | Optional `npx` Install Command | When to Load / Suggest |
|---|---|---|---|---|
| [`unslop.md`](unslop.md) | [heydamir/unslop](https://github.com/heydamir/unslop) | `unslop` | `npx --yes skills add heydamir/unslop -g -y --full-depth -s unslop` | Redlining vibecoded/AI-looking screens; enforcing *"one bright element, quiet chrome"* and product-authentic visuals. |
| [`taste-skill.md`](taste-skill.md) | [Leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill) | `design-taste-frontend` (+ local variants: `minimalist-ui`, `high-end-visual-design`, `industrial-brutalist-ui`, `stitch-design-taste`, `redesign-existing-projects`) | `npx --yes skills add Leonxlnx/taste-skill -g -y` | Dealing researched art directions (`scripts/draw.mjs`) and checking live browser DOM against slop rules (`scripts/inspect.mjs`). |
| [`antislop-ui.md`](antislop-ui.md) | [Vanszs/AntiSlopUI](https://github.com/Vanszs/AntiSlopUI) | `antislop-design` | `npx --yes skills add Vanszs/AntiSlopUI -g -y --full-depth -s antislop-design` | Deterministic P0 AI-slop ban filter (gradients, Inter-only defaults, fake stats, emoji icons), CSV palette/type research, and `references/animation.md` motion rules. |
| [`emil-kowalski-skills.md`](emil-kowalski-skills.md) | [emilkowalski/skills](https://github.com/emilkowalski/skills) | `emil-design-eng`, `gestures`, `pick-ui-library`, `fix-layout-shift`, `learn-taste`, `break-ui` (+ optional mobile: `mobile-native`, `apple-design`) | `npx --yes skills add emilkowalski/skills -g -y --full-depth -s emil-design-eng gestures pick-ui-library fix-layout-shift learn-taste break-ui` | Linear/Vercel-caliber tactile component feel, touch gestures, spring physics, and layout stability. |
| [`vercel-web-and-suggested-skills.md`](vercel-web-and-suggested-skills.md) | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | `web-design-guidelines` | `npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s web-design-guidelines` | Auditing accessibility, focus states, touch hit targets, keyboard navigation, and form ergonomics. |
| [`awesome-design-md.md`](awesome-design-md.md) | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md/tree/main) | *(Fetched per brand via script)* | `../scripts/fetch-brand-design-md.sh list` / `fetch <brand>` | Grounding a prototype or multi-theme token set in one of 134 analyzed real-world brand `DESIGN.md` systems. |
| [`impeccable.md`](impeccable.md) | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) · [impeccable.style](https://impeccable.style/#language) | `impeccable` | `npx --yes skills add pbakaus/impeccable -g -y --full-depth -s impeccable` *(or project-local `npx impeccable install`)* | Explicit design steering vocabulary (`bolder`, `quieter`, `delight`, `polish`, `critique`, `audit`) + 62-rule slop check. |
| [`make-interfaces-feel-better.md`](make-interfaces-feel-better.md) | [jakubkrehel/make-interfaces-feel-better](https://github.com/jakubkrehel/make-interfaces-feel-better) | `make-interfaces-feel-better` | `npx --yes skills add jakubkrehel/make-interfaces-feel-better -g -y --full-depth -s make-interfaces-feel-better` | Micro-craft pass: concentric border radii, optical alignment, layered transparent shadows vs structural borders, `tabular-nums`, hit areas. |

---

## 3. Motion & Transition Calibration Skills

| Skill Card | Upstream Repo | Installed Skill Name(s) | Optional `npx` Install Command | When to Load / Suggest |
|---|---|---|---|---|
| [`emil-kowalski-skills.md`](emil-kowalski-skills.md) | [emilkowalski/skills](https://github.com/emilkowalski/skills) | `animate`, `choreograph`, `animation-vocabulary`, `animation-performance`, `find-animation-opportunities`, `improve-animations`, `remove-animations`, `review-animations`, `animate-expo` | `npx --yes skills add emilkowalski/skills -g -y --full-depth -s animate choreograph animation-vocabulary animation-performance find-animation-opportunities improve-animations remove-animations review-animations` | Dialing UI transitions **up** (`choreograph`, `animate`, `improve-animations`) or **down** (`remove-animations`), and auditing 60/120fps performance. |
| [`lottie-motion-design.md`](lottie-motion-design.md) | [lottiefiles/motion-design-skill](https://github.com/lottiefiles/motion-design-skill) | `motion-design` | `npx --yes skills add lottiefiles/motion-design-skill -g -y --full-depth -s motion-design` | Timing, easing curves, 1/3 stagger rule, Disney principles adapted for UI, and brand motion personality archetypes. |
| [`motionmaxxing.md`](motionmaxxing.md) | [Tejashmakwana/motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) | `motionmaxxing` | `npx --yes skills add Tejashmakwana/motionmaxxing -g -y --full-depth -s motionmaxxing` | High-ambition GSAP kinetic choreography, promo stings, and measured frame-accurate motion sequences. |
| [`antislop-ui.md`](antislop-ui.md) | [Vanszs/AntiSlopUI](https://github.com/Vanszs/AntiSlopUI) | `antislop-design` (`references/animation.md`) | `npx --yes skills add Vanszs/AntiSlopUI -g -y --full-depth -s antislop-design` | Preventing gratuitous pulsing, floating blobs, and non-composited layout animations. |

---

## 4. Product Brief & Launch Showcase Skill

| Skill Card | Upstream Repo | Installed Skill Name(s) | Optional `npx` Install Command | When to Load / Suggest |
|---|---|---|---|---|
| [`cinetic.md`](cinetic.md) | [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | `cinetic` | `npx --yes skills add Leonxlnx/cinetic -g -y --full-depth -s cinetic` | Directing and rendering a story-driven Remotion 4 product launch / brief film after the user approves the UI design and requests a showcase. |

---

## 5. Suggested Additional & Internal Companion Skills

| Skill Card | Source | Installed Skill Name(s) | Optional `npx` Install Command | Why Suggested |
|---|---|---|---|---|
| [`vercel-web-and-suggested-skills.md`](vercel-web-and-suggested-skills.md) | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `vercel-react-view-transitions`, `writing-guidelines`, `composition-patterns` | `npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s vercel-react-view-transitions writing-guidelines composition-patterns` | Native View Transitions API for shared-element A2UI state morphs; human microcopy rules that strip AI clichés; clean compound component APIs. |
| [`suggested-companion-skills.md`](suggested-companion-skills.md) | `derek-agent-skills` (internal) & `android/skills` | `interaction-driven-animation`, `adaptive-ui-checklist`, `adaptive`, `edge-to-edge`, `styles` | `npx --yes skills add android/skills -g --full-depth -y` *(internal skills are already in this repo)* | 1:1 finger/scroll gesture tracking with velocity springs, thumb-zone & foldable ergonomics, and edge-to-edge mobile polish. |
| [`suggested-companion-skills.md`](suggested-companion-skills.md) | [anthropics/skills](https://github.com/anthropics/skills) | `frontend-design` | `npx --yes skills add anthropics/skills -g -y --skill frontend-design` | Optional supplementary reference for bold editorial web compositions when brainstorming extra vibe prototypes. |
