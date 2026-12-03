# Motion & Element Transition Calibration ("Dial Up or Lower It")

Reference for Stage 5 of [`product-design-studio/SKILL.md`](../SKILL.md).

---

## 1. The Mandatory Motion Question

Once the core product design exists (at **Level 3 — Tactile Spring Baseline**), always ask in Interactive Mode:

> *"Motion and UI element transitions are set to **Level 3 (Tactile Spring Baseline)**. Want me to **dial motion up** (Level 4 choreographed transitions / Level 5 kinetic showcase), **dial it down** (Level 2 crisp utility / Level 1 minimal), or keep it here?"*

---

## 2. Five-Level Motion Scale & On-Demand Skill Mapping

| Level | Mode Name | Timing & Physics | Element Transitions | Skills Loaded On Demand |
|---|---|---|---|---|
| **1** | **Whisper / Reduced** | `0ms`–`90ms` opacity only; respects `prefers-reduced-motion: reduce` | Instant state swaps, subtle cross-fade only where spatial continuity requires it | `remove-animations` (`emilkowalski/skills`) |
| **2** | **Crisp Utility** | `110ms`–`160ms`, `cubic-bezier(0.2, 0, 0, 1)`, press `scale(0.98)` | Fast sheet/popover open, zero stagger, zero overshoot | `emil-design-eng`, `remove-animations`, `animation-performance` |
| **3 *(Default)*** | **Tactile Spring** | `160ms`–`240ms`, `cubic-bezier(0.16, 1, 0.3, 1)` or critically damped spring (`stiffness: 380, damping: 32`); press `scale(0.97)` | 1:1 finger-tracked gestures (`interaction-driven-animation`), smooth A2UI card insertions, shared-element state morphs | `interaction-driven-animation`, `gestures`, `make-interfaces-feel-better` |
| **4** | **Choreographed Delight** | `200ms`–`320ms` expressive springs, **1/3 stagger rule** (`25–40ms` per item, capped at `<150ms` total stagger) | Shared-element View Transitions (`document.startViewTransition`), morphing status icons/Lottie states, tactile sheet detents | `animate`, `choreograph`, `motion-design` (`lottiefiles/motion-design-skill`), `vercel-react-view-transitions` |
| **5** | **Kinetic Signature** | Measured GSAP / spring curves, multi-stage spatial continuity | Hero object-to-panel carries, scroll/gesture-scrubbed stage reveals, expressive celebratory or alert escalations | `motionmaxxing` (`Tejashmakwana/motionmaxxing`), `choreograph`, `motion-design` |

---

## 3. Non-Negotiable Motion Engineering Rules

1. **Product Vibe Alignment**:
   - **Calm apps (planners, notes, reading)**: favor smooth, unhurried, zero-bounce deceleration (`cubic-bezier(0.22, 1, 0.36, 1)`).
   - **Urgent apps (incident triage, alerts, live ops)**: favor snappy, immediate response (`120–170ms`) on controls; never delay critical actions behind entrance staggers.
2. **1:1 Gesture Tracking (`interaction-driven-animation`)**:
   - While a finger is dragging a sheet, carousel, swipe action, or slider, position tracks finger delta 1:1 with zero duration tween. On release, continue smoothly from current position + finger release velocity. If touched mid-settle, catch immediately with no jump.
3. **Compositor-Only Performance (`animation-performance` & `fix-layout-shift`)**:
   - Animate `transform`, `opacity`, and `clip-path` (or View Transitions API snapshots). Avoid animating `width`, `height`, `top`, `left`, or `margin` on the main thread.
   - Always include `@media (prefers-reduced-motion: reduce)` fallback mapping down to Level 1.
4. **Anti-Slop Motion Filter (`Vanszs/AntiSlopUI`)**:
   - Ban infinite pulsing glows, floating background blobs, gratuitous `bounce` easing on enterprise/utility buttons, and >400ms blocking modal entrances.
