---
name: design
description: >-
  Triggered by `/derek-agent-skills:design`, `/derek-skills:design`, "design router", or "design studio". Dedicated design router for Derek's agent skills. Routes product UI/UX creation from features and functionalities to product-design-studio (3-5 single-page A2UI vibe showcases, product-aligned color psychology, mix-and-match multi-theming, 2+ designer debate, motion dial, and Cinetic product briefs), and manages on-demand loading or npx installation suggestions for external UI, anti-slop, brand, motion, and launch-film skills.
---

# Design Router (`/derek-agent-skills:design`, `/derek-skills:design`)

Central entry point for UI/UX design, product prototyping with **A2UI**, anti-slop visual polish, motion calibration, multi-designer critique, and product-brief films.

---

## 1. On-Demand Loading & `npx` Suggestion Protocol

Keep context lean. Never load all linked design skills into context at once.

1. **Classify the request** using the routing table in Section 2.
2. **Select at most 1 to 3 relevant skills** from [`linked-skills/README.md`](linked-skills/README.md).
3. **Check local availability** in `~/.agents/skills/<skill-name>/SKILL.md` (or run [`scripts/check-or-install-design-skills.sh --check`](scripts/check-or-install-design-skills.sh)):
   - **If installed**: load only the selected skill file(s) on demand when needed for the current step, or tell the user which skill(s) you recommend loading.
   - **If not installed (optional skill)**: suggest the skill to the user with a one-line explanation of why it fits and provide the exact `npx` install command from [`linked-skills/README.md`](linked-skills/README.md) before proceeding (or ask if you should run it).

---

## 2. Task Router

| Goal / Request | Primary Skill / Workflow | Companion Linked Skills (Load On Demand) |
|---|---|---|
| **Design a proposed product from features & functionalities** (3–5 single-page vibe choices, A2UI, touch-friendly, theme/font mixing, designer debate, motion dial, optional product brief) | [`product-design-studio/SKILL.md`](product-design-studio/SKILL.md) | `a2ui`, `design-taste-frontend` or `impeccable`, `unslop` / `antislop-design`, `make-interfaces-feel-better` |
| **Quick skill picker or lightweight UI pass** | [`../ui-design-skills/SKILL.md`](../ui-design-skills/SKILL.md) | Matching entry in [`linked-skills/README.md`](linked-skills/README.md) |
| **Fix existing UI that looks AI-generated ("vibecoded")** | [`linked-skills/unslop.md`](linked-skills/unslop.md) | `antislop-ui`, `impeccable` (`critique`, `polish`), `make-interfaces-feel-better` |
| **Build agent-generated / streaming native UI at runtime** | [`linked-skills/a2ui.md`](linked-skills/a2ui.md) | `make-interfaces-feel-better`, `adaptive-ui-checklist` |
| **Match an established brand's design language (`DESIGN.md`)** | [`linked-skills/awesome-design-md.md`](linked-skills/awesome-design-md.md) | [`scripts/fetch-brand-design-md.sh`](scripts/fetch-brand-design-md.sh), `impeccable` |
| **Audit accessibility, hit targets, forms, focus, and UI microcopy** | [`linked-skills/vercel-web-and-suggested-skills.md`](linked-skills/vercel-web-and-suggested-skills.md) | `web-design-guidelines`, `writing-guidelines`, `adaptive-ui-checklist` |
| **Add, dial up, or dial down UI animations & transitions** | [`linked-skills/emil-kowalski-skills.md`](linked-skills/emil-kowalski-skills.md) | `lottie-motion-design`, `vercel-react-view-transitions`, `interaction-driven-animation` |
| **Create a product brief video or launch showcase film** | [`linked-skills/cinetic.md`](linked-skills/cinetic.md) | `motionmaxxing`, [`product-design-studio/references/product-brief-cinetic.md`](product-design-studio/references/product-brief-cinetic.md) |

---

## 3. Core Non-Negotiables Across All Design Work

1. **Product-Aligned Color & Emotional Register**:
   - Colors must reflect what the product actually does and how the user should feel using it:
     - **Calm / Planning / Notes / Focus / Wellness**: low-arousal tinted neutrals (warm stone, paper, linen, soft slate) paired with calm sage, muted mineral blue, or forest accents.
     - **Urgent / Alert / Incident Ops / Countdown / Dispatch**: quiet high-contrast neutral chrome (deep charcoal or crisp chalk) paired with unmistakable signal red, vermilion, or amber reserved for urgent states, SLA timers, and critical actions.
     - **Precision / Finance / Engineering / Data**: high-legibility neutral surfaces, `tabular-nums`, structural hairline dividers, and strict semantic status colors.
     - **Warm Consumer / Culinary / Hospitality / Craft**: tactile earth, terracotta, espresso, olive, or warm cream tones grounded in real photography/materials.
2. **No AI-Generated Tells**:
   - Never default to purple-to-cyan gradients, glowing cards, `Inter` everywhere without typographic hierarchy, 3-column generic icon cards, emoji badges (`✨`), or AI filler words (`Seamless`, `Elevate`, `Unleash`, `Next-Gen`).
3. **Delightful & Touch-Friendly by Default**:
   - Minimum `44x44px` (`48x48dp` on Android) hit targets, thumb-friendly primary actions, immediate tactile press states, 1:1 finger-tracked gestures (`interaction-driven-animation`), and zero hover-only traps.
4. **Post-Design Checkpoints**:
   - Once an initial design is ready, ask whether to **dial motion up or lower it**.
   - Once the UI and motion are settled, ask whether to create a **Product Brief Showcase** (interactive brief or `cinetic` launch film), unless running in unattended Automatic Mode.

---

## 4. Directory Contents

- [`product-design-studio/SKILL.md`](product-design-studio/SKILL.md) — End-to-end Product Design Studio workflow and multi-agent debate bot.
- [`linked-skills/README.md`](linked-skills/README.md) — Directory of all linked UI, A2UI, brand, motion, and brief skills (plus suggested companions) with on-demand triggers and `npx` install commands.
- [`scripts/check-or-install-design-skills.sh`](scripts/check-or-install-design-skills.sh) — Inspects installed status in `~/.agents/skills` and installs selected optional skills via `npx`.
- [`scripts/fetch-brand-design-md.sh`](scripts/fetch-brand-design-md.sh) — Lists and downloads individual brand `DESIGN.md` specs from `VoltAgent/awesome-design-md` on demand.
