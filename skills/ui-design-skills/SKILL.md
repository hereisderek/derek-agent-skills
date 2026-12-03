---
name: ui-design-skills
description: Triggered by `/derek-agent-skills:design`, `/derek-skills:design`, `/derek-skills:ui-design-skills`, "design skills" or "ui skills". Curated UI, visual design and motion skills and when to use each. Use for any task that designs, redesigns, polishes or reviews a user interface (web, mobile, landing page, dashboard), adds animation or transitions, or fixes "AI-looking" generic UI; also when the user asks which design skill to use. Routes to unslop, impeccable, taste-skill, AntiSlopUI, emilkowalski/skills, web-design-guidelines, make-interfaces-feel-better, motion-design and awesome-design-md, and says when to offer the motion dial and a Cinetic product-brief film.
---

# UI design skills (`/derek-agent-skills:design`, `/derek-skills:design`, `/derek-skills:ui-design-skills`)

Trigger words: `/derek-agent-skills:design` (also `/derek-skills:design`), `/derek-skills:ui-design-skills`, "design skills", "ui skills". When invoked by one of these, start at section 1 and ask what is being designed.

Load **only the skill(s) that match the task**; do not read all of them. If a skill below is not installed, offer its install line (section 5) instead of improvising its rules from memory. These are suggestions: pick other good skills when the task calls for it and say why.

> **Designing a proposed product from features & functionalities?** Use [`skills/design/product-design-studio/SKILL.md`](../design/product-design-studio/SKILL.md) (and [`skills/design/linked-skills/README.md`](../design/linked-skills/README.md)) for 3–5 single-page A2UI vibe showcases, product-aligned color palettes, mix-and-match multi-theming, and 2+ designer agent debates.

## 1. Pick by task

| Task | Use first | Then / also |
|---|---|---|
| New UI from scratch, avoid generic "AI look" | `design-taste-frontend` (taste-skill) or `impeccable` | `antislop-design`, `high-end-visual-design` |
| Existing UI looks vibecoded, fix it | `unslop` | `redesign-existing-projects`, `impeccable` (critique, audit, polish) |
| Review UI against rules (a11y, forms, focus, layout, copy) | `web-design-guidelines` (Vercel) | `impeccable` audit |
| Brand-matching UI ("make it look like Stripe/Linear") | a `DESIGN.md` from awesome-design-md (section 4) | `impeccable` for vocabulary |
| Small details that make it feel better (hit areas, shadows, text wrap, hover, icon swaps) | `make-interfaces-feel-better` | `emil-design-eng` |
| Add animation or transitions | `animate`, `choreograph`, `animation-vocabulary` (Emil Kowalski) | `motion-design` (Lottie), `vercel-react-view-transitions` (React route/element transitions) |
| Animation feels slow, janky or layout shifts | `animation-performance`, `fix-layout-shift`, `review-animations` | `improve-animations` |
| Dial animation down | `remove-animations` | `animation-performance` |
| Gestures, drag, swipe | `gestures` (Emil) | `interaction-driven-animation` (this repo) |
| Choose a component library | `pick-ui-library` | `material-3` for Android/Compose |
| UI an agent generates at runtime | `a2ui` | |
| Android / Compose UI | `android`, `adaptive-ui-checklist` (this repo), `material-3` | `wear-compose-m3` for Wear |
| Design file work | `figma-*` skills | |

## 2. Workflow for a design task

1. **Understand**: audience, product, platform, existing design system. Ask one short question only if the brief is too thin to start.
2. **Direction**: load one taste/vocabulary skill (`design-taste-frontend`, `impeccable`, or `unslop` for a fix) and a layout/quality guide (`web-design-guidelines`). Avoid stacking more than three skills; they pull in different directions.
3. **Build the first design** with a restrained, purposeful amount of motion.
4. **Ask the motion question (always, once the first design exists)**:
   > "Motion is at a moderate level now. Want it dialed **up** (richer transitions between elements, shared-element and staggered entrances), **down** (fewer, quicker, subtler), or kept as is?"
   Then apply: up = `choreograph`, `animate`, `motion-design`, `vercel-react-view-transitions`; down = `remove-animations`. Always respect `prefers-reduced-motion`, keep UI animation roughly 150 to 300 ms, animate only `transform`/`opacity` where possible, and re-check with `animation-performance` / `review-animations`.
5. **Verify** in a real browser or simulator (screenshots, dark mode, narrow and wide), then run `unslop`/`impeccable` critique or `web-design-guidelines` as a review pass.
6. **Ask the showcase question (once the design works)**:
   > "Want a product brief or short launch film that showcases the design and how it works? I can make one with Cinetic."
   Only on a yes, load `cinetic` (Leonxlnx/cinetic). Do not generate one unprompted.

## 3. The skills

| Skill (install name) | Source | What it is for | Notes |
|---|---|---|---|
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop) | Turns vibecoded, AI-looking UI into a designed interface | Best for fixing existing UI |
| `design-taste-frontend` and the rest of the taste set | [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill) | Art direction, reference images, browser check; variants: `high-end-visual-design`, `minimalist-ui`, `industrial-brutalist-ui`, `redesign-existing-projects`, `image-to-code`, `gpt-taste`, `stitch-design-taste` | Already on the agent LXC |
| `antislop-design` | [Vanszs/AntiSlopUI](https://github.com/Vanszs/AntiSlopUI) | Anti-AI-slop filter, palette and research steering | Small project (low stars): skim it before trusting. Also listed for motion |
| `impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Design vocabulary with steering (polish, bolder) and review (critique, audit) commands; site https://impeccable.style | |
| `animate`, `choreograph`, `animation-vocabulary`, `animation-performance`, `find-animation-opportunities`, `improve-animations`, `review-animations`, `remove-animations`, `fix-layout-shift`, `gestures`, `break-ui`, `learn-taste`, `pick-ui-library`, `emil-design-eng` | [emilkowalski/skills](https://github.com/emilkowalski/skills) | Emil Kowalski's UI engineering and animation skills | Mobile-only extras not installed by default: `animate-expo`, `mobile-native`, `apple-design`, `write-swift`; also `ask-emil`, `ask-sonner`, `prototype` (clashes with mattpocock's `prototype`) |
| `web-design-guidelines` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | Web interface guideline review (a11y, UX, layout) | Same repo has `vercel-react-view-transitions` (installed), other Vercel skills are not |
| `make-interfaces-feel-better` | [jakubkrehel/make-interfaces-feel-better](https://github.com/jakubkrehel/make-interfaces-feel-better) | Small craft details that improve feel | |
| `motion-design` | [lottiefiles/motion-design-skill](https://github.com/lottiefiles/motion-design-skill) | Timing, easing, choreography, Disney principles for UI | Use for the "dial up" step |
| `motionmaxxing` | [Tejashmakwana/motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) | Motion graphics and video polish | For **videos and motion graphics**, not UI components |
| `cinetic` | [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | Cinematic launch films and motion design from code | Only for the product-brief showcase, on request |

## 4. awesome-design-md (reference, not a skill)

[VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) is a collection of `DESIGN.md` files extracted from well-known brand design systems. It has no `SKILL.md`, so it is not installed. To match a brand: fetch that brand's `DESIGN.md` from the repo into the project root (as `DESIGN.md`), read it, and build against its tokens, type and component rules. Do not copy brand logos or imitate a real brand's identity for a different product without being asked.

## 5. Install (global, into `~/.agents/skills`)

On the agent LXC these are declared in `skills.list` (proxmox-services, `services/2026-agent/opt-config/skills/skills.list`) and installed by `manage-skills.sh sync`. Elsewhere, install what is missing:

```bash
npx --yes skills add heydamir/unslop -g -y --full-depth -s unslop
npx --yes skills add Vanszs/AntiSlopUI -g -y --full-depth -s antislop-design
npx --yes skills add pbakaus/impeccable -g -y --full-depth -s impeccable
npx --yes skills add jakubkrehel/make-interfaces-feel-better -g -y --full-depth -s make-interfaces-feel-better
npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s web-design-guidelines vercel-react-view-transitions
npx --yes skills add emilkowalski/skills -g -y --full-depth -s animate animation-performance animation-vocabulary break-ui choreograph emil-design-eng find-animation-opportunities fix-layout-shift gestures improve-animations learn-taste pick-ui-library remove-animations review-animations
npx --yes skills add lottiefiles/motion-design-skill -g -y --full-depth -s motion-design
npx --yes skills add Tejashmakwana/motionmaxxing -g -y --full-depth -s motionmaxxing
npx --yes skills add Leonxlnx/cinetic -g -y --full-depth -s cinetic
```

The catalog entry `ui-design-skills` in `skills/preferred-skills/skills.json` runs these, so `preferred-skills install ui-design-skills` installs the set.

Skill count matters: every installed skill adds its description to every session's context. The set above is the working core; add `animate-expo`, `mobile-native`, `apple-design` or `write-swift` from Emil's repo only for mobile work.

## 6. Proactive suggestion (on load)

When the project has `package.json` with a UI framework (react, next, vue, svelte, astro, tailwind), an `index.html`, a Compose or SwiftUI UI, or the request is about "design", "UI", "landing page", "redesign", "animation" or "looks generic": suggest the matching row of section 1, name the one or two skills to use, then follow section 2 (including both questions).
