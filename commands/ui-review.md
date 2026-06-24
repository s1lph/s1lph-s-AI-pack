Review UI/UX code for design quality, accessibility, and best practices.

Use the ui-ux-pro-max skill to check the code against UX guidelines.

Steps:
1. Read the file or component specified by the user.
2. Run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "accessibility animation z-index loading" --domain ux`
3. Run: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "web interface aria focus" --domain web`
4. Check the code against the Pre-Delivery Checklist from the skill:
   - No emojis as icons (use SVG)
   - All clickable elements have `cursor-pointer`
   - Hover states don't cause layout shift
   - Color contrast meets 4.5:1 minimum
   - Focus states visible for keyboard nav
   - Responsive at 375px, 768px, 1024px, 1440px
   - `prefers-reduced-motion` respected
5. Report findings with specific line numbers and fix suggestions.

Input: $ARGUMENTS