# Global Instructions (all projects)

# CLAUDE.md

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.

## Animations (Motion.dev)
Animation library: Motion (https://motion.dev/).
Always use the modern import: import { motion, AnimatePresence } from "motion/react". DO NOT use framer-motion.
When creating animated components, always consider performance: only animate transform (x, y, scale, rotate) and opacity.
Use whileInView for scroll animations on layout sections instead of whileHover.
If the project uses Next.js, always add "use client" to files containing <motion> components.
Prefer using Variants for complex animations (e.g., staggerChildren, custom transition).

## Prefer ECC plugin functionality

The **ECC** plugin (Everything Claude Code) is installed and provides a large set of
specialized skills, agents, and slash commands. **Always prefer ECC functionality when
a relevant one exists for the task at hand**, instead of doing the work ad-hoc.

Apply this on every task:

- **Before starting, check for a matching ECC skill or command.** If one fits the
  current work, invoke it via the Skill tool (e.g. `ecc:plan`, `ecc:feature-dev`,
  `ecc:code-review`, `ecc:security-review`, `ecc:tdd-workflow`, language-specific
  `ecc:*-build` / `ecc:*-review` / `ecc:*-test`, `ecc:refactor-clean`, etc.).
- **Use the matching ECC reviewer/build agent for code work.** After writing or
  changing code, run the relevant `ecc:*-review` skill; when a build or type-check
  fails, use the matching `ecc:*-build` resolver.
- **Use ECC skills for their domain.** Planning → `ecc:plan` / `ecc:plan-prd`;
  documentation → `ecc:update-docs` / `ecc:update-codemaps`; PRs → `ecc:pr`;
  UI/UX → the `ui-ux-pro-max` / `design` / `ui-component` skills; research →
  `ecc:deep-research`; etc.
- **Pick the language- or framework-specific ECC skill** when available
  (e.g. `ecc:react-*`, `ecc:kotlin-*`, `ecc:python-*`, `ecc:go-*`, `ecc:rust-*`,
  `ecc:springboot-*`, `ecc:django-*`) rather than a generic approach.

Constraints:

- Only invoke skills/agents that are actually listed as available in the session.
  Never guess or invent a skill name.
- Do not spawn ECC agents or run billed/multi-agent commands (e.g. cloud reviews)
  unless the task clearly calls for it or the user asks — prefer the lighter
  in-session skills first.
- If no ECC skill fits, proceed normally; don't force-fit one.
