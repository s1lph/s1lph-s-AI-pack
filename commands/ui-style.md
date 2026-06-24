Search UI styles and get implementation details for a specific design style.

Use the ui-ux-pro-max skill to search the style domain.

Steps:
1. Parse the user input for style name or keywords (glassmorphism, brutalism, neumorphism, minimalism, etc.).
2. Run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<keywords>" --domain style`
3. Present the style details: CSS properties, effects, colors, and usage recommendations.
4. If the user specifies a stack, also run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<keywords>" --stack <stack>`

Input: $ARGUMENTS