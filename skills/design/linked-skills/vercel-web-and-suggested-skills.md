# Vercel Web Guidelines & Suggested Skills (`vercel-labs/agent-skills`)

- **Repository**: https://github.com/vercel-labs/agent-skills
- **Web Design Guidelines Path**: https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines
- **Suggested Additional Skills from Same Repo**:
  - `react-view-transitions`: https://github.com/vercel-labs/agent-skills/tree/main/skills/react-view-transitions
  - `writing-guidelines`: https://github.com/vercel-labs/agent-skills/tree/main/skills/writing-guidelines
  - `composition-patterns`: https://github.com/vercel-labs/agent-skills/tree/main/skills/composition-patterns
- **Local Installed Paths**:
  - `~/.agents/skills/web-design-guidelines/SKILL.md`
  - `~/.agents/skills/vercel-react-view-transitions/SKILL.md` (or `react-view-transitions`)
  - `~/.agents/skills/writing-guidelines/SKILL.md`
  - `~/.agents/skills/composition-patterns/SKILL.md`
- **Optional `npx` Install**:
  ```bash
  npx --yes skills add vercel-labs/agent-skills -g -y --full-depth -s \
    web-design-guidelines vercel-react-view-transitions writing-guidelines composition-patterns
  ```

## When to Load or Suggest

- **`web-design-guidelines`**: Accessibility, keyboard/focus rings, touch target sizing, form ergonomics, and layout review.
- **`vercel-react-view-transitions`** *(Suggested)*: Silky shared-element transitions between A2UI cards, detail views, and theme states.
- **`writing-guidelines`** *(Suggested)*: Crisp, human UI microcopy and product brief text free of AI filler.
- **`composition-patterns`** *(Suggested)*: Clean slot/compound component architecture for custom A2UI catalogs.
