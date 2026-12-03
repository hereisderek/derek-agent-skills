# Domain-Aligned Color Schemes, Touch Ergonomics & Anti-Slop Contract

Reference for [`product-design-studio/SKILL.md`](../SKILL.md).

---

## 1. Product-Semantic Color Architecture

Every palette must reflect the **purpose, pacing, and emotional stakes** of the proposed product. Never apply a random SaaS blue/indigo or AI purple-cyan gradient.

### Domain-to-Palette Matrix

| Product Archetype | Emotional & Functional Goal | Ground / Chrome Neutrals | Primary & Semantic Accents | Contrast & Pacing |
|---|---|---|---|---|
| **Planners, Calendars, Notes, Journaling, Focus, Wellness** | Calm clarity, low cognitive load, long-session comfort | Warm paper (`#F7F5F0`), soft stone (`#EFECE6`), oat, or calm dusk slate (`#16191D`) | Muted sage (`#3D6B58`), mineral blue (`#3B6684`), warm cedar, soft moss | Soft structural hairlines; generous breathing room; zero harsh neon |
| **Urgent Ops, Incident Response, Triage, Dispatch, Countdowns, Security Alerts** | Instant scanability, unmistakable priority escalation | Disciplined neutral chrome: deep graphite (`#0F1115`) or high-clarity chalk (`#F8F9FA`) | Signal red (`#D92D20` / `#F04438`), vermilion (`#E03E1A`), high-vis amber (`#F79009`) **reserved strictly for urgent items, SLA breaches, and primary escalations** | High figure-ground contrast; `tabular-nums` for live timers; calm chrome so alert colors never lose signal |
| **Finance, Trading, Engineering, Telemetry, Developer Tools** | Precision, trust, zero ambiguity | Crisp neutral canvas (`#FAFAFA` or `#0B0D10`), subtle elevated cards | Ink/charcoal primary action; strict semantic emerald (`+`), crimson (`-`), cobalt (`selection`) | Tight alignment, monospace numeric columns, zero decorative blur |
| **Culinary, Hospitality, Travel, Craft, Editorial Commerce** | Tactile warmth, appetite, physical materiality | Linen (`#FAF6F0`), espresso (`#1C1714`), warm travertine | Terracotta (`#C2593F`), olive, saffron, deep burgundy | Rich editorial display serif + clean sans; real photography as the bright element |
| **Creative Tools, Music, Social, Learning** | Tactile playfulness, responsive energy | Tinted neutral ground so user content takes center stage | 1 expressive signature hue + clear state tokens | Tactile spring press states, physical-feeling sliders/knobs/pills |

### Color Rules Across All Themes
1. **90 / 8 / 2 Ratio**: ~90% tinted neutrals (canvas, elevated surfaces, quiet chrome), ~8% typography/ink hierarchy, ~2–5% purposeful accent color.
2. **Never Pure `#000000` Text on Pure `#FFFFFF`**: Use tinted off-blacks (`#141517`, `#1F2328`) and slightly warm/cool off-whites (`#FAF9F6`, `#F6F8FA`), except in explicit OLED / High-Contrast accessibility themes.
3. **Multi-Theme Token Discipline**: Define semantic tokens (`--surface-canvas`, `--surface-card`, `--surface-interactive`, `--ink-primary`, `--ink-muted`, `--accent-brand`, `--status-urgent`, `--status-calm`, `--border-subtle`) so switching between *Daylight*, *Warm Paper*, *Dark Slate*, or *High-Urgency Mode* never requires rewriting component markup.

---

## 2. Hard Anti-Slop Ban List

A prototype fails review if it contains any of the following machine-generated tells:

- **Visual Slop**:
  - Purple-to-blue or magenta-to-cyan gradients, gradient headlines, or neon box-shadow glows across cards.
  - Default `Inter` / `Roboto` / `Arial` used monotonously for both display headlines and body without scale/tracking contrast.
  - Symmetric 3-column "icon-in-a-tinted-circle + bold title + 2-line blurb" SaaS feature grids.
  - Heavy glassmorphism over floating colorful blobs, or thick decorative borders around every nested group.
  - Emojis used as UI icons, navigation bullets, or `"✨ AI Powered"` pill badges.
- **Copy & Data Slop**:
  - AI filler verbs and slogans: *"Elevate"*, *"Seamless"*, *"Unleash"*, *"Supercharge"*, *"Next-Gen"*, *"Game-changer"*, *"Not just X. It's Y."*
  - `Lorem Ipsum`, `"John Doe"`, `"Acme Corp"`, or invented `"99.9% / 10x faster"` stat walls. Always populate controls with realistic domain data from the user's proposed product.

---

## 3. Touch-Friendly & Micro-Craft Standards

1. **Hit Targets & Thumb Ergonomics**:
   - Interactive controls must have at least **`44x44px` (`48x48dp` on Android)** touchable area (use invisible hit-slop/padding on compact visual icons) with `>= 8px` separation between adjacent targets.
   - Place primary frequent actions in bottom or lower-middle thumb zones on mobile/portrait layouts; keep destructive actions separated from confirm taps.
   - Never hide essential actions behind `:hover`—every capability must be discoverable and operable by touch.
2. **Tactile Feedback**:
   - Every touchable button, card, toggle, or chip must have an immediate `:active` / pointer-down state (e.g., `transform: scale(0.97)` or subtle surface darkening within 1 frame) and `:focus-visible` ring.
3. **Concentric Geometry & Optical Polish** (`make-interfaces-feel-better`):
   - **Concentric radii**: When a rounded child sits inside a padded rounded container, enforce `r_outer = r_inner + padding` (e.g., `r_inner = 10px` + `padding = 8px` -> `r_outer = 18px`).
   - **Optical alignment**: Nudge play triangles, directional arrows, and leading button icons optically (`1–2px`) rather than relying on raw bounding-box centering.
   - **Numeric stability**: Apply `font-variant-numeric: tabular-nums` to all clocks, countdowns, badges, prices, sliders, and metrics so digits never jitter during interaction.
