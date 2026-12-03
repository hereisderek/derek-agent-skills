---
name: product-design-studio
description: >-
  End-to-end product UI/UX design workflow and multi-agent design bot. Turns a proposed product's features and functionalities into 3 to 5 (or user-specified) modern, non-AI-looking, touch-friendly single-page A2UI vibe showcases with product-aligned color schemes, supports mix-and-match multi-theming (themes, palettes, fonts, styles), runs optional 2+ designer agent debates, calibrates animations up or down, and optionally builds a Cinetic product brief showcase.
---

# Product Design Studio (`/derek-skills:product-design-studio`)

Turn a proposed product's features and functionalities into a refined, touch-friendly, **A2UI-ready** interface that looks human-crafted rather than AI-generated.

---

## 0. Operating Mode & On-Demand Skill Loading

### Operating Modes
- **Interactive Mode (Default)**: Pause at each decision gate so the user chooses the vibe direction/combinations, resolves multi-designer trade-offs, sets the motion dial, and decides on a product brief showcase.
- **Automatic Mode** (triggered when the user says `auto`, `automatic mode`, or requests an unattended run): Do not block on intermediate prompts. Run the multi-designer debate internally, resolve trade-offs via a Lead Design Director against the product brief, keep tactile Level 3 motion unless the domain requires quieter/bolder motion, and deliver a complete summary of every decision made.

### On-Demand Skill Selection (Never Load Everything at Once)
Before starting each stage, check [`../linked-skills/README.md`](../linked-skills/README.md) and [`../scripts/check-or-install-design-skills.sh --check`](../scripts/check-or-install-design-skills.sh):
1. Pick **only the 1–3 linked skills** needed for the current stage.
2. If installed in `~/.agents/skills/<name>/SKILL.md`, read them on demand (or ask the user if they want a specific optional lens loaded).
3. If missing, suggest the skill to the user along with its exact `npx --yes skills add ...` install command rather than guessing its contents from memory.
   - Required protocol baseline: **A2UI** (`npx --yes skills add a2ui-project/a2ui -g --full-depth -s a2ui a2ui-migration -y`).

---

## Stage 1 — Product Intake & Domain Color Grounding

1. **Confirm Product Scope**:
   - Extract or ask concisely for:
     1. Core **features and functionalities** of the proposed product.
     2. Primary **target devices / form factors** (mobile touch, tablet/kiosk, responsive web, cross-platform A2UI).
     3. Any explicit constraints (prototype count if different from 3–5, required brand references, multi-theme requirements, or Automatic Mode).
2. **Ground the Color Scheme in the Product's Domain** (see [`references/domain-color-and-anti-slop.md`](references/domain-color-and-anti-slop.md)):
   - Never pick arbitrary gradients or generic SaaS blue/purple. Derive each prototype's palette from the product's functional and emotional register:
     - **Calm / Planner / Notes / Habit / Reading / Wellness**: soft low-arousal surfaces (warm paper, oat, mist, soft slate) with calm sage, eucalyptus, muted mineral blue, or warm sand accents.
     - **Urgency / Incident Triage / Alerts / Countdown / Live Dispatch**: disciplined neutral ground (deep graphite or crisp chalk) so **signal red, vermilion, or high-visibility amber** commands immediate attention strictly on urgent states, timers, and primary escalations.
     - **Precision / Finance / DevTools / Analytics**: high-contrast neutral chrome, `tabular-nums`, hairline structural dividers, and semantic status tokens.
     - **Tactile Consumer / Culinary / Travel / Craft**: warm material tones (terracotta, linen, espresso, olive) paired with real domain imagery and expressive editorial typography.

---

## Stage 2 — Generate 3 to 5 Single-Page Vibe Showcases (A2UI + Touch-First)

Load on demand: `a2ui`, plus 1–2 direction/craft skills (`design-taste-frontend` or `impeccable`, `unslop` / `antislop-design`, `make-interfaces-feel-better`). Optionally fetch a reference `DESIGN.md` via `../scripts/fetch-brand-design-md.sh` if the user names an inspiration brand.

1. **Prototype Count**:
   - Build **3 to 5 distinct single-page showcases** by default, or the **exact number specified by the user**.
2. **What Each Single-Page Showcase Must Demonstrate** (see [`references/a2ui-vibe-showcases.md`](references/a2ui-vibe-showcases.md)):
   - **Real Product Functionality**: Render an interactive single-page slice of the user's actual proposed features (e.g., an interactive schedule block & quick-capture bar for a planner; a live triage queue & escalation action sheet for an urgent ops app). Never use `Lorem Ipsum` or generic marketing stat walls.
   - **Genuinely Distinct Direction per Page**: Vary theme polarity (warm daylight, crisp light, deep dark, high-contrast tactile), domain-appropriate color schema, font pairing (editorial serif + grotesque, geometric humanist, precision mono + neo-grotesque), surface treatment, and layout rhythm across all 3–5 choices.
   - **Touch-Friendly & Delightful**:
     - Minimum `44x44px` (`48x48dp`) touch targets with generous spacing.
     - Primary actions placed in natural thumb/reach zones.
     - Immediate press feedback (`scale(0.97)` / tactile spring) and gesture-friendly sheets/toggles/segmented controls with zero hover-only traps.
     - Concentric border radii (`outer_radius = inner_radius + padding`) and optical icon alignment.
   - **A2UI Architecture Native**:
     - Express layout surfaces and interactive widgets cleanly against **A2UI v1.0 / v0.9** component catalog concepts (`Surface`, `Card`, `Button`, `TextField`, `ChoiceGroup`, `Slider`, `Modal`/`Sheet`, plus custom domain catalog components) backed by clean CSS custom properties / JSON tokens (`--bg-canvas`, `--bg-surface`, `--text-primary`, `--accent-primary`, `--font-display`, `--font-sans`, `--radius-card`, etc.).
   - **Comparison Harness**:
     - Provide each vibe as a clean single page (or mount all 3–5 inside [`templates/vibe-lab-harness.html`](templates/vibe-lab-harness.html) with a collapsible switcher pill so every detail—color, theme, font, radius, density—can be inspected full-bleed and adjusted live).

---

## Stage 3 — User Direction, Mix-and-Match & Multi-Theme Synthesis

*(In Interactive Mode, present the 3–5 showcases and ask the user how to proceed. In Automatic Mode, synthesize the strongest direction + light/dark semantic tokens automatically.)*

Support any of the following user choices:
1. **Single Winner**: Advance one prototype and refine specific details (hue, contrast, font size, spacing, control style).
2. **Cross-Prototype Mix-and-Match**: Combine specific layers across choices (for example: *"Prototype 1 layout + Prototype 3 font pairing + Prototype 2 calm sage palette + Prototype 4 tactile button style"*).
3. **Multi-Theme / Multi-Schema Architecture**: Support multiple switchable **themes, color schemas, font presets, or style densities** in the final product (e.g., *Calm Focus* + *Urgent Sprint* + *OLED Night*, or user-customizable font/surface presets) via a unified semantic token layer that drives all A2UI catalog components without duplicating layout logic.

---

## Stage 4 — Multi-Designer Agent Debate (2+ Designers)

*(In Interactive Mode, ask: **"Would you like me to run a critique and debate between two (or three) designer agents to sharpen the design before finalizing?"** In Automatic Mode, run this step automatically.)*

Follow [`references/designer-debate-protocol.md`](references/designer-debate-protocol.md):
1. Spawn **2 (or 3) Designer Subagents** with distinct critical lenses:
   - **Designer 1 — Quiet Craft & Touch Functionalist** (`unslop`, `make-interfaces-feel-better`, `emil-design-eng`, `gestures`): strips visual noise, enforces *"one bright element, quiet chrome"*, checks optical alignment, concentric radii, and thumb-zone speed.
   - **Designer 2 — Domain Character & Signature Delight Director** (`design-taste-frontend`, `impeccable`, `awesome-design-md`): pushes unmistakable product personality, domain-authentic color emotion (calm vs urgent), expressive typography, and memorable tactile moments.
   - **Designer 3 *(Optional — include when A2UI complexity or multi-theming is high)*** — **A2UI Systems & Accessibility Critic** (`a2ui`, `web-design-guidelines`, `adaptive-ui-checklist`, `writing-guidelines`): audits A2UI catalog boundaries, multi-theme contrast (`WCAG AA/AAA`), hit targets, and human microcopy.
2. Run a structured critique + rebuttal round:
   - **Consensus improvements** (where designers agree) are ready to apply immediately.
   - **Genuine trade-offs** (e.g., denser power-user single-screen view vs calmer progressive-disclosure sheet):
     - **Interactive Mode**: present the 1–3 trade-offs concisely and let the user decide.
     - **Automatic Mode**: a **Lead Design Director** resolves each trade-off against the product's core goal and applies the winning changes.

---

## Stage 5 — Build Core A2UI Design & Calibrate Motion ("Dial Up or Lower It")

1. **Assemble the Refined Product Design**:
   - Build the full feature views, multi-theme token sheet (`DESIGN.md` + `tokens.css` / `tokens.json`), and A2UI catalog/surface definitions with a **balanced Level 3 tactile motion baseline** (150–250ms `cubic-bezier(0.16, 1, 0.3, 1)` transitions, 1:1 finger-tracked gestures via `interaction-driven-animation`, `transform`/`opacity`-only compositing, `prefers-reduced-motion` support).
2. **Always Ask the Motion Calibration Question** *(Interactive Mode)*:
   > *"Animations and element transitions are currently at a balanced tactile baseline. Would you like to **dial motion up** (richer shared-element transitions, choreographed staggers, expressive state morphs), **dial it down** (faster, subtler, minimal transitions), or keep it as is?"*
3. **Apply Selected Motion Level** (see [`references/motion-dial-calibration.md`](references/motion-dial-calibration.md)):
   - **Dial Up (Levels 4–5)**: Load on demand (or suggest via `npx`) `animate`, `choreograph`, `motion-design` (`lottiefiles/motion-design-skill`), `vercel-react-view-transitions`, and `motionmaxxing` (for hero kinetic moments). Verify 60/120fps smoothness with `animation-performance` and `fix-layout-shift`.
   - **Dial Down (Levels 1–2)**: Load on demand `remove-animations` and tighten transitions to crisp 100–150ms utility feedback or instant state swaps.

---

## Stage 6 — Optional Product Brief Showcase (`cinetic`)

Once the UI design and motion calibration are complete, ask *(Interactive Mode)*:
> *"Would you like to create a **Product Brief Showcase** to present the product's design, features, and user flows — as an **interactive brief page**, a **Cinetic launch walkthrough film**, or both?"*

If the user says **yes** (see [`references/product-brief-cinetic.md`](references/product-brief-cinetic.md)):
1. Check whether `cinetic` (`Leonxlnx/cinetic`) is installed (`~/.agents/skills/cinetic/SKILL.md`). If missing, offer:
   ```bash
   npx --yes skills add Leonxlnx/cinetic -g -y --full-depth -s cinetic
   ```
2. Load `cinetic` (and `writing-guidelines` if installed) on demand.
3. Build the requested deliverable:
   - **Interactive Product Brief**: A cohesive narrative page combining the problem/value brief, live touchable A2UI feature surfaces, interactive theme/font/motion toggles, and architecture/catalog summary.
   - **Cinetic Launch / Brief Film**: A Remotion 4 project using the exact finalized palette, fonts, and product UI surfaces—structured around a clear user story, 0.8–2.2s beat pacing, carried transitions, and real feature interactions.

---

## Reference Files & Templates

- [`references/domain-color-and-anti-slop.md`](references/domain-color-and-anti-slop.md) — Product-aligned color psychology, anti-AI-slop rules, and touch/craft geometry.
- [`references/a2ui-vibe-showcases.md`](references/a2ui-vibe-showcases.md) — Spec for building 3–5 single-page A2UI showcases and composable multi-theme tokens.
- [`references/designer-debate-protocol.md`](references/designer-debate-protocol.md) — Prompts and synthesis workflow for 2+ Designer Subagents (Interactive vs. Automatic Mode).
- [`references/motion-dial-calibration.md`](references/motion-dial-calibration.md) — Concrete specs for Motion Levels 1–5 and on-demand motion skill mapping.
- [`references/product-brief-cinetic.md`](references/product-brief-cinetic.md) — Turning finalized designs into an interactive brief or `Leonxlnx/cinetic` launch film.
- [`references/gemini-gem-prompt.md`](references/gemini-gem-prompt.md) — Standalone copy-paste system prompt for a custom Gemini Gem / design bot.
- [`templates/vibe-lab-harness.html`](templates/vibe-lab-harness.html) — Single-file interactive switcher & live token/theme/font/motion mixer shell.
