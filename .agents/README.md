# `.agents/` — AI agent config, single source of truth

This directory holds **all agent config** for this monorepo: rules, per-package context, skills and slash commands. It generates tool-specific outputs (Cursor, Claude Code, etc.) via [`scripts/sync.ts`](./scripts/sync.ts).

## Why

Cursor and Claude Code both need the same architectural rules but consume them in different formats:

- **Cursor** reads `.cursor/rules/*.mdc` (one file per rule, frontmatter-based scoping)
- **Claude Code** reads `CLAUDE.md` at repo root + `<package>/CLAUDE.md` at package roots

Maintaining both by hand drifts. `.agents/` is the source; every tool-specific target is generated.

## Layout

```
.agents/
├── AGENTS.md                # root context (symlinked to /CLAUDE.md, /AGENTS.md)
├── README.md                # this file
├── rules/                   # the actual rule files
│   ├── _shared/             # rules that apply across packages
│   ├── backend/             # NestJS/MikroORM/GraphQL/Lambda rules
│   ├── frontend/            # React/Vite/Apollo/Tailwind rules
│   ├── mobile/              # Flutter/Riverpod/ferry/Amplify rules
│   └── iaac/                # Terragrunt/AWS rules
├── packages/                # per-package context (symlinked to <pkg>/CLAUDE.md)
│   ├── backend.md
│   ├── frontend.md
│   ├── mobile.md
│   └── iaac.md
├── skills/<name>/SKILL.md   # agent skills (Cursor reads natively; linked into .claude/skills/)
├── commands/<name>.md       # slash commands that are not skills (linked into .claude/commands/ + .cursor/commands/); skills are already invocable as /<skill>
└── scripts/
    ├── sync.ts              # the codegen script
    ├── rules-check.ts       # rules ↔ repo drift checker
    ├── package.json
    └── tsconfig.json
```

## Rule file format

Every file under `rules/` has YAML frontmatter:

```yaml
---
name: backend-architecture           # used for the generated .mdc filename
description: Short summary           # shown in Cursor rule picker
globs: ["backend/src/**/*.ts"]      # array → Cursor comma-separated string
alwaysApply: false                  # Cursor: applies regardless of glob match
applies_to: [cursor, claude]        # which tools should consume this rule
priority: high                      # informational (sync.ts doesn't use it yet)
---

# Markdown body — the rule content
```

## Running sync

```bash
cd .agents/scripts
pnpm install                # first time only
pnpm sync                   # regenerate outputs

# CI: verify outputs are committed and up to date
pnpm sync:check             # exit 1 if anything differs
```

## What `sync.ts` does

1. **Cursor rules** — for each `rules/**/<name>.md`, writes `.cursor/rules/<flat-name>.mdc` with Cursor-compatible frontmatter (strips `applies_to`, `priority`) and relative links rebased to `.cursor/rules/`
2. **Root symlinks** — creates `/CLAUDE.md` and `/AGENTS.md` as symlinks to `.agents/AGENTS.md`
3. **Package symlinks** — creates `<pkg>/CLAUDE.md` and `<pkg>/AGENTS.md` as symlinks to `.agents/packages/<pkg>.md`
4. **Skill / command links** — symlinks each `skills/<name>/` into `.claude/skills/`, each `commands/<name>.md` into `.claude/commands/` and `.cursor/commands/`
5. **Stale cleanup** — removes `.cursor/rules/*.mdc` files and adapter symlinks that no longer have a source in `.agents/`

## When to edit what

- **Edit `.agents/rules/<category>/<name>.md`** — to change a rule's content
- **Edit `.agents/packages/<pkg>.md`** — to update a package's ambient context
- **Edit `.agents/AGENTS.md`** — to update repo-wide context (it is read via the root symlinks, so write links relative to the repo root; `.agents/packages/<pkg>.md` links are relative to `<pkg>/`; `pnpm rules:check` verifies both)
- **Never edit** `.cursor/rules/*.mdc` directly — changes are overwritten by `sync.ts`
- **Add/remove `.agents/skills/<name>/` or `.agents/commands/<name>.md`** — then `pnpm sync` and commit the symlinks
- **Never edit** symlinked `CLAUDE.md` / `AGENTS.md` or anything under `.claude/skills|commands`, `.cursor/commands` — edit the source in `.agents/`

## Adding a new rule

```bash
# 1. Create the source
cat > .agents/rules/frontend/new-rule.md <<'EOF'
---
name: frontend-new-rule
description: What this rule covers
globs: ["frontend/src/**/*.tsx"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Rule Content

Body of the rule...
EOF

# 2. Sync
cd .agents/scripts && pnpm sync

# 3. Commit both source and generated output
git add .agents/rules/frontend/new-rule.md .cursor/rules/frontend-new-rule.mdc
git commit -m "feat(agents): add frontend-new-rule"
```
