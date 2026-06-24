Generate a complete design system for the specified project or component.

Use the ui-ux-pro-max skill: run `python3 .claude/skills/ui-ux-pro-max/scripts/search.py` with `--design-system` flag.

Steps:
1. Parse the user input: extract product type, industry, style keywords, and tech stack.
2. Run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<keywords>" --design-system -p "<project name>"`
3. Present the resulting design system (style, palette, typography, effects, anti-patterns).
4. Ask if the user wants to persist it (`--persist`) or generate page-specific overrides.

Input: $ARGUMENTS