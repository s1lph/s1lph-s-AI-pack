# s1lph's AI pack
### Here you can find CLAUDE.MD file. Use it for global claude instructions.
### Path: C:\Users\username\.claude\CLAUDE.md
## ! This requires ECC plugin installed
## What's in this pack
- `CLAUDE.md` — global Claude instructions (→ `~/.claude/CLAUDE.md`)
- `skills/` — personal Claude Code skills (e.g. `ui-ux-pro-max`)
- `commands/` — personal slash commands (`animate`, `chart`, `design`, `fonts`, `palette`, `ui-review`, `ui-style`)
- `install.sh` — one-shot bootstrap for a new machine (copies the above + installs the plugins below)

## Quick setup on a new machine
```bash
brew install --cask claude-code        # built-in anthropic-skills come with the app
git clone https://github.com/s1lph/s1lph-s-AI-pack.git
cd s1lph-s-AI-pack && bash install.sh
```
Restart Claude Code afterwards so new plugins/skills load.

## Claude Code plugins (installed by `install.sh` from marketplaces)
| Plugin | Marketplace source |
|--------|--------------------|
| `superpowers` | `obra/Superpowers` |
| `frontend-design` | `anthropics/claude-code` |
| `cybersecurity-skills` (817 skills) | `mukul975/Anthropic-Cybersecurity-Skills` |

Manual equivalent:
```bash
claude plugin marketplace add obra/Superpowers
claude plugin marketplace add anthropics/claude-code
claude plugin marketplace add mukul975/Anthropic-Cybersecurity-Skills
claude plugin install superpowers@superpowers-dev
claude plugin install frontend-design@claude-code-plugins
claude plugin install cybersecurity-skills@anthropic-cybersecurity-skills
```

## Manual skills/commands copy (without install.sh)
```bash
mkdir -p ~/.claude/skills ~/.claude/commands
cp -R skills/.   ~/.claude/skills/
cp -R commands/. ~/.claude/commands/
```

## Optional — headroom (context-compression CLI, not included)
Needs Python 3.10+; install separately if wanted:
```bash
brew install pipx && pipx install "headroom-ai[proxy]"   # then: headroom wrap claude
```
