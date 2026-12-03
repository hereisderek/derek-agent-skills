# Multi-Designer Agent Debate Protocol

Reference for Stage 4 of [`product-design-studio/SKILL.md`](../SKILL.md).

---

## 1. When to Run

- **Interactive Mode (Default)**: Ask the user after they select or mix their vibe direction (or right after the initial unified design):
  > *"Want me to have two (or three) designer agents with contrasting philosophies debate and critique this design to push it further? Unless you want automatic resolution, I will bring any real trade-offs back to you to decide."*
- **Automatic Mode**: Run the 2-designer (or 3-designer) debate automatically without pausing, then have the Coordinator / Lead Design Director resolve trade-offs and apply improvements.

---

## 2. Designer Personas & Assigned Skill Lenses

Spawn independent subagents (e.g., via `invoke_subagent`, `swarm`, or `orca` workers named descriptively after their role) so each evaluates the design from a genuine, non-overlapping point of view:

### Designer 1: `designer-quiet-craft` (Tactile Restraint & Ergonomics)
- **On-Demand Skills**: `unslop`, `make-interfaces-feel-better`, `emil-design-eng`, `gestures`
- **Mandate**:
  - Hunt down every remaining trace of AI slop, decorative noise, competing accents, or visual bloat.
  - Enforce *"one bright element, quiet chrome"*, concentric border radii, optical alignment, `tabular-nums`, and fast one-handed touch reachability (`>= 44x48px` targets, zero hover traps).
  - Challenge features or embellishments that slow down the core user loop.

### Designer 2: `designer-domain-character` (Brand Voice, Color Emotion & Delight)
- **On-Demand Skills**: `design-taste-frontend` (`taste-skill`), `impeccable`, and optional `awesome-design-md` reference
- **Mandate**:
  - Prevent "clean but forgettable" generic minimalism. Ask: *"If you cover the app title, can you still tell what product this is?"*
  - Push domain-authentic color emotion (e.g., deeper calm for a planner; sharper unmistakable urgency hierarchy for alert/ops tools), stronger typographic contrast, and 1–2 tactile signature interactions that make users love touching the interface.

### Designer 3 *(Optional — Add for Complex A2UI / Multi-Theme / Cross-Platform Apps)*: `designer-a2ui-systems`
- **On-Demand Skills**: `a2ui`, `web-design-guidelines`, `adaptive-ui-checklist`, `writing-guidelines`
- **Mandate**:
  - Audit how cleanly the design decomposes into reusable **A2UI catalog components** and streaming surfaces.
  - Verify multi-theme token parity (light/dark/calm/urgent contrast ratios `>= 4.5:1`), responsive/foldable adaptation, and crisp human UI microcopy.

---

## 3. Two-Round Debate Structure

Keep the debate sharp and bounded (no open-ended chatter):

1. **Round 1 — Independent Redline Critique (Parallel)**:
   - Each designer inspects the selected prototype(s), token sheet, and feature list (plus browser screenshots when available).
   - Each returns:
     - **Top 3 Concrete Improvements** (specific component, token, layout, or interaction change + why).
     - **1 Thing to Cut or Simplify**.
     - **1 Signature Detail to Elevate**.
2. **Round 2 — Cross-Critique & Trade-Off Extraction**:
   - Compare the designers' proposals (or let Designer 1 & Designer 2 respond once to each other's strongest point) and classify every proposal into two buckets:
     - **Bucket A — Consensus Wins**: Improvements that increase both craft clarity and domain character without conflict (e.g., fixing concentric radii, moving primary CTA into the thumb zone, sharpening alert-red contrast, replacing generic copy).
     - **Bucket B — Genuine Design Trade-Offs (1 to 3 items max)**: Choices where both sides have valid merits (e.g., *Calm single-task focus card vs. dense full-day timeline visible at once*; *Warm serif display voice vs. ultra-crisp Swiss grotesque*).

---

## 4. Decision Gate (Interactive vs. Automatic Mode)

- **In Interactive Mode**:
  1. Briefly summarize the **Consensus Wins** from the debate.
  2. Present the **1–3 Trade-Offs** with Designer 1's argument vs. Designer 2's argument in 1–2 plain sentences each, and ask the user to pick (or blend).
  3. Apply the user's decisions immediately.
- **In Automatic Mode**:
  1. Act as **Lead Design Director**: weigh each trade-off against the proposed product's primary user goal, urgency profile, and touch ergonomics.
  2. Apply all Consensus Wins plus the selected trade-off resolutions, and include a concise **Debate Decision Log** in the output so the user can see what changed and why.
