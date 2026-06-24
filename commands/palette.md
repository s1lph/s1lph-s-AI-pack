Search and recommend color palettes for a project or component.

Use the ui-ux-pro-max skill to search the color domain.

Steps:
1. Parse the user input for product type, mood, or industry keywords.
2. Run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<keywords>" --domain color`
3. Present the recommended palettes with hex values and usage guidance.
4. If the user wants more options, search with alternative keywords.

Input: $ARGUMENTS