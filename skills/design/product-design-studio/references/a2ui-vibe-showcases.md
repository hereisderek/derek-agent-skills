# A2UI Single-Page Vibe Showcases & Mix-and-Match Architecture

Reference for Stage 2 and Stage 3 of [`product-design-studio/SKILL.md`](../SKILL.md).

---

## 1. Single-Page Vibe Showcase Specification

Generate **3 to 5 prototypes** by default (or the exact count requested by the user). Each choice must be **one self-contained page** that lets the user immediately feel the product's direction without scrolling through multi-page wireframes.

### Required Anatomy of Each Single-Page Prototype
1. **Live Slice of the Proposed Product (75–85% of viewport)**:
   - Renders 2–4 core features/functionalities provided by the user as working, touchable UI elements (e.g., interactive task time-blocker + focus timer; urgent incident card + one-tap escalation drawer; smart filter chips + live data view).
   - Uses realistic domain items, statuses, and interactions.
2. **Compact Design DNA Strip (15–25% or toggleable drawer)**:
   - Displays the prototype's **Vibe Name**, **Color Swatches** (ground, surface, ink, semantic accents), **Font Pairing** (Display + UI + Mono), **Radius/Border Spec**, and **A2UI Component Mapping** so the user knows exactly what can be kept, swapped, or mixed.
3. **Genuine Divergence Across the 3–5 Choices**:
   - Every prototype must differ across **at least four axes** (palette/polarity, typography voice, surface depth, layout density, and interaction metaphor). Example spread for a 4-option run:
     - **Option A — Calm Tactile Daylight**: Warm paper ground, editorial serif headings + humanist sans UI, soft layered elevation, bottom thumb-bar.
     - **Option B — Crisp Swiss Functional**: High-legibility chalk ground, neo-grotesque + tabular mono, 1px structural hairlines, dense split-pane workspace.
     - **Option C — Focused Dark / OLED Craft**: Deep tinted slate ground, subtle inner-lit borders, high-contrast focal accent, gesture-sheet workflow.
     - **Option D — Expressive / Signal-Driven** *(or Brand-Calibrated via `awesome-design-md`)*: Bold typographic scale, tactile physical controls, domain-specific high-energy or urgent accent system.

---

## 2. A2UI Protocol Alignment (`a2ui-project/a2ui`)

All showcases and final designs must be structured so an agent can stream UI updates as **declarative A2UI surfaces** rendered by native client components—never relying on `eval` or arbitrary HTML injection at runtime.

### Protocol Rules
1. Read `~/.agents/skills/a2ui/SKILL.md` (and `node_modules/@a2ui/*/README.md` or `https://a2ui.org/llms.txt` when writing live SDK code). Current protocol is **v1.0** (v0.9 supported in `@a2ui/web_core/v0_9/basic_catalog`; v0.8 deprecated).
2. Separate every design into three clean layers:
   - **Layer 1 — Semantic Design Tokens** (`tokens.css` / `tokens.json`): Themeable variables for color schema, typography, spacing, border radius, and motion timing.
   - **Layer 2 — Trusted Component Catalog**: Native client components (`Card`, `Button`, `ChoiceGroup`, `TextField`, `Slider`, `Sheet`, `TimelineBlock`, `AlertBanner`, etc.) styled exclusively through Layer 1 tokens and touch-friendly hit targets.
   - **Layer 3 — A2UI Surface & Data Model Payloads**: Declarative component trees + bound state data (`MessageProcessor` + `A2uiSurface` on React/Lit/Angular, `a2ui_flutter` + `a2ui_core` on Flutter, or native SwiftUI / Jetpack Compose renderers).

### Platform Mapping Quick Table
| Target Stack | A2UI Packages | Showcase Strategy |
|---|---|---|
| **Web / React** | `@a2ui/react`, `@a2ui/web_core` | Render live `<A2uiSurface>` with custom themed catalog or interactive HTML/React prototype + exported v1.0 catalog/surface JSON. |
| **Web Components / Lit / Vanilla** | `@a2ui/lit`, `@a2ui/web_core` | Self-contained HTML showcase using `templates/vibe-lab-harness.html` + A2UI surface schema. |
| **Flutter** | `a2ui_flutter`, `a2ui_core` | Prototype vibe choices visually first (HTML/Web or Flutter widget preview), then map tokens to `ThemeExtension` + `a2ui_flutter` catalog builders. |
| **Android (Jetpack Compose) / iOS (SwiftUI)** | Compose Agentic / A2UI SwiftUI | Prototype single-page vibes rapidly for visual sign-off, then emit Material 3 / SwiftUI token themes + A2UI component renderers. |

---

## 3. Composable Mix-and-Match & Multi-Theme Token Schema

Structure CSS/JSON variables into **four independent, swappable axes** so the user can freely combine prototypes or ship multi-theme support:

```css
/* Axis 1: Color Schema (e.g., data-palette="calm-sage" | "urgent-crimson" | "slate-night") */
[data-palette="calm-sage"] {
  --bg-canvas: #f6f5f0;
  --bg-surface: #ffffff;
  --bg-subtle: #eceae2;
  --ink-primary: #181c19;
  --ink-secondary: #555e58;
  --accent-primary: #356350;
  --accent-on-primary: #ffffff;
  --accent-urgent: #c93b2b;
  --border-hairline: rgba(24, 28, 25, 0.09);
}

[data-palette="urgent-ops"] {
  --bg-canvas: #0f1115;
  --bg-surface: #171a21;
  --bg-subtle: #202530;
  --ink-primary: #f4f6f8;
  --ink-secondary: #98a2b3;
  --accent-primary: #f04438;
  --accent-on-primary: #ffffff;
  --accent-warning: #f79009;
  --border-hairline: rgba(244, 246, 248, 0.10);
}

/* Axis 2: Font Pairing (data-fonts="editorial" | "precision" | "humanist") */
[data-fonts="editorial"] {
  --font-display: 'Instrument Serif', 'Newsreader', Georgia, serif;
  --font-sans: 'Plus Jakarta Sans', 'Switzer', system-ui, sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
}

/* Axis 3: Surface & Radius Style (data-style="soft-tactile" | "swiss-crisp" | "pill-friendly") */
[data-style="soft-tactile"] {
  --radius-outer: 20px;
  --radius-inner: 12px; /* outer (20) - padding (8) = 12 (concentric) */
  --radius-control: 12px;
  --shadow-card: 0 1px 2px rgba(0, 0, 0, 0.04), 0 8px 24px rgba(0, 0, 0, 0.04);
}
```

With these orthogonal attributes (`data-palette`, `data-fonts`, `data-style`, `data-motion`), the user can:
- Pick **one** prototype wholesale,
- Mix **Palette B + Fonts A + Surface Style C**, or
- Ship **all selected palettes/themes/fonts as user-switchable modes** in the final product.
