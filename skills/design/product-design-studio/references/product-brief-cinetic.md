# Product Brief & Cinetic Showcase Workflow

Reference for Stage 6 of [`product-design-studio/SKILL.md`](../SKILL.md).

---

## 1. Asking the Showcase Question

Once the product UI design and motion calibration are settled, ask *(Interactive Mode)*:

> *"Would you like me to create a **Product Brief Showcase** highlighting the product's design, features, and flows? We can make:*
> 1. *An **Interactive Product Brief Page** (live touchable A2UI feature walkthrough + theme/font/motion switcher + architecture brief),*
> 2. *A **Cinetic Product Launch / Brief Film** (`Leonxlnx/cinetic` Remotion 4 video), or*
> 3. *Both."*

Do not generate a Remotion video unprompted unless the user asked for one or opted in at this gate.

---

## 2. Option A — Interactive Product Brief Page

Ideal for stakeholder review, engineering handoff, and live touch testing:
- **Section 1 — Product Premise & Problem**: Crisp 2–3 sentence brief (load `writing-guidelines` if installed; zero AI buzzwords).
- **Section 2 — Interactive Feature Walkthrough**: Live embedded A2UI surfaces demonstrating each proposed feature with real sample state transitions.
- **Section 3 — Design System & Multi-Theme Matrix**: Live switcher for the chosen theme(s), domain color palette tokens, font pairings, concentric radius rules, and Motion Dial preview (`Levels 1–5`).
- **Section 4 — A2UI Component Catalog Spec**: Lists every native catalog component, its bound data props, and cross-platform renderer notes.

---

## 3. Option B — Cinetic Launch / Product Brief Film (`Leonxlnx/cinetic`)

### Check / Install Prerequisite
Check `~/.agents/skills/cinetic/SKILL.md`. If not installed, offer:
```bash
npx --yes skills add Leonxlnx/cinetic -g -y --full-depth -s cinetic
```
*(Optional companion for kinetic stings: `npx --yes skills add Tejashmakwana/motionmaxxing -g -y --full-depth -s motionmaxxing`)*

### Handoff Rules from Product Design Studio -> `cinetic`
1. **One Continuous World**: Reuse the **exact finalized tokens** (`--bg-canvas`, `--ink-primary`, `--accent-primary`, `--font-display`, `--font-sans`) from the approved product design. Never invent a disconnected dark-neon video theme if the product is a calm daylight planner.
2. **Story Over Feature Bullet Slides**:
   - Beat 1 (0–20%): Show the real user friction/cost in context.
   - Beat 2 (20–30%): Introduce the turn inside the actual product surface (never a floating slogan slide).
   - Beats 3–5 (30–85%): Walk through 3–5 core proposed features acting on **the same realistic user object** (e.g., the same trip plan, day schedule, or live incident ticket), showing touch press -> response -> carried transition into the next view (`0.8–2.2s` per beat).
   - Final Beat (85–100%): Visible payoff + quiet product mark lockup.
3. **Zero Video Slop**: No corner HUD timecodes, no `"01 / FEATURE"` tracked-caps labels, no fake `"10x FASTER"` stat walls, and no generic `Meet X — The Future of Y` slogans.
