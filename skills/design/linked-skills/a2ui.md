# A2UI (`a2ui-project/a2ui`)

- **Repository**: https://github.com/a2ui-project/a2ui
- **Documentation & LLM Index**: https://a2ui.org · https://a2ui.org/llms.txt
- **Local Installed Path**: `~/.agents/skills/a2ui/SKILL.md` (migration guide: `~/.agents/skills/a2ui-migration/SKILL.md`)
- **Optional `npx` Install**:
  ```bash
  npx --yes skills add a2ui-project/a2ui -g --full-depth -s a2ui a2ui-migration -y
  ```

## Role in Product Design Studio

- Streams declarative UI **surfaces**, **catalog components**, and a **data model** (current protocol **v1.0**; v0.9 supported on web renderers; v0.8 deprecated).
- Renders through the host app's **own trusted native components** (`@a2ui/react`, `@a2ui/lit`, `@a2ui/angular`, `a2ui_flutter`, SwiftUI, Jetpack Compose), keeping custom themes, typography, and touch interactions intact without executing untrusted agent code.
- Always inspect installed package docs or `https://a2ui.org/llms.txt` before emitting A2UI message payloads; never guess message or field names from memory.
