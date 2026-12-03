# Make Interfaces Feel Better (`jakubkrehel/make-interfaces-feel-better`)

- **Repository**: https://github.com/jakubkrehel/make-interfaces-feel-better
- **Local Installed Path**: `~/.agents/skills/make-interfaces-feel-better/SKILL.md`
- **Optional `npx` Install**:
  ```bash
  npx --yes skills add jakubkrehel/make-interfaces-feel-better -g -y --full-depth -s make-interfaces-feel-better
  ```

## Core Craft Rules Applied

1. **Concentric Border Radius**: `outer_radius = inner_radius + padding` on all nested cards, inputs, and buttons.
2. **Optical Alignment**: Manual optical offsets on asymmetric icons (play triangles, chevrons, back arrows) and icon-plus-label touch buttons.
3. **Shadows vs. Borders**: Multi-layer low-opacity shadows for elevation; 1px hairline borders strictly for structural separation and focus/selection states.
4. **Typography & Hit Areas**: `font-variant-numeric: tabular-nums` on counters/prices/timers, `text-wrap: balance` on headings, and expanded invisible touch padding on compact controls.
