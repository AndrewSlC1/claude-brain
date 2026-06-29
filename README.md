# 🧠 claude-brain

Single source of truth for your Claude Code "brain": ~1000 skills across engineering,
database, system design, finance, legal, C-level advisory, product, marketing, ops.
Portable across machines via git.

## What's inside

| Source | Skills | Type | Domains |
|---|---|---|---|
| `sources/alireza-claude-skills` | ~763 | plugin marketplace `claude-code-skills` | engineering (core + advanced), C-level advisory, finance, product, marketing, compliance/QMS, PM, research |
| `sources/jeffallan-claude-skills` | 66 | plugin marketplace | full-stack developer (languages, frontend/backend, infra, DevOps, security, data/ML) |
| `sources/w95-corporate-skills` | 166 | loose skills (copied) | executive, finance, HR, marketing, sales, legal, ops, product, data |

All of them are symlinked into `~/.claude/skills/` with prefixes:
- `az-*`  → alireza   · `jf-*` → jeffallan   · `corp-*` → w95 corporate

## Use it on THIS machine
Already wired. Just **restart Claude Code** and the skills load.

## Use it on a NEW machine (the "everywhere" part)
Claude Code does **not** sync CLI skills to your account. Git does. One time:

1. Push this folder to your own private GitHub repo:
   ```bash
   cd ~/claude-brain
   gh repo create claude-brain --private --source=. --push   # or: git remote add origin <url> && git push -u origin main
   ```
2. On any new machine:
   ```bash
   git clone <your-repo-url> ~/claude-brain
   ~/claude-brain/install.sh
   ```
   Restart Claude Code. Done — same brain, everywhere.

## Turn it off / on
```bash
~/claude-brain/unlink-skills.sh   # disable (removes symlinks only)
~/claude-brain/link-skills.sh     # re-enable
```
> ~1000 skills add context overhead. If sessions feel heavy, disable and re-enable
> just the domains you need (the sources stay; you control what's linked).

## Official Anthropic plugins (Section A) — run these ONCE in interactive Claude Code
These can't be added from inside a session (the `/plugin` panel is interactive). Paste in your terminal Claude Code:

```
/plugin marketplace add anthropics/knowledge-work-plugins
/plugin install finance@knowledge-work-plugins
/plugin install product-management@knowledge-work-plugins
/plugin install marketing@knowledge-work-plugins
/plugin install sales@knowledge-work-plugins
/plugin install legal@knowledge-work-plugins
/plugin install data@knowledge-work-plugins
/plugin install enterprise-search@knowledge-work-plugins
/plugin install productivity@knowledge-work-plugins

/plugin marketplace add anthropics/claude-plugins-official
/plugin install code-review@claude-plugins-official
/plugin install code-simplifier@claude-plugins-official
/plugin install security-guidance@claude-plugins-official
/plugin install aws-startup-advisor@claude-plugins-official
```

These two community marketplaces can ALSO be added the same way instead of the symlink method:
```
/plugin marketplace add alirezarezvani/claude-skills
/plugin marketplace add jeffallan/claude-skills
```

## True account-synced surface = Claude Cowork / claude.ai (web)
The knowledge-work plugins (finance, legal, marketing, sales, product, data) also load in
**Claude Cowork on claude.ai**, which IS tied to your account and follows you on any
browser sign-in — no per-machine setup. Add them from the web app's plugin menu.
