# `.cursor/` — Cursor harness config

Shared agent config is authored once and consumed by both Claude Code and Cursor.
Cursor natively compat-loads the shared surfaces, so only genuinely divergent
config lives here. Verified against cursor.com/docs on 2026-07-08 (Cursor 3.x).

## What Cursor loads from where

| Surface | Source | How Cursor gets it |
|---|---|---|
| Skills (`/grilling`, `/tdd`, …) | `.agents/skills/` | native path — loaded as-is, do NOT copy here |
| Slash commands (git: `/commit`, `/create-branch`, `/create-pr`) | `.agents/commands/` | **generated** symlinks → [commands/](./commands/) by the sync script |
| Rules | `.agents/rules/**` | **generated** → [rules/](./rules/) by the same sync script |
| Repo context | `.agents/AGENTS.md` | root `AGENTS.md` symlink (read natively) |
| MCP servers | authored here | [mcp.json](./mcp.json) (hand-maintained twin of root `.mcp.json` — update BOTH when servers change) |
| Headless-CLI permissions | authored here | [cli.json](./cli.json) — allow-list mirrors `.claude/settings.json`; deny-list enforces the IaC-apply ban (mirrored in `.claude/settings.json`) |
| Plugin enablement | written by Cursor | [settings.json](./settings.json) — created by `/add-plugin superpowers` (project scope); committed so the enablement intent travels with the repo. Plugin content caches per-machine under `~/.cursor/plugins/cache/` |

## Regenerating

```bash
cd .agents/scripts && pnpm sync    # regenerates rules + command links; `pnpm sync:check` in CI
```

Never edit `rules/*.mdc` here — edit the sources and re-sync.


## One-time setup in Cursor

1. MCP servers from [mcp.json](./mcp.json) are picked up on open (Cursor currently enables project servers by default; every tool *call* still asks for approval). figma triggers OAuth on first use.
2. Skills library: the committed [settings.json](./settings.json) already enables the `superpowers` plugin at project scope (verified marketplace listing). Plugin content caches per-machine — if the skills don't appear on a fresh machine, run `/add-plugin superpowers` once.
3. `typescript-lsp` / `playwright` / `security-guidance` Claude plugins have no Cursor install and none is needed: Cursor has native code intelligence and a built-in Browser tool.

## Duplication notes

- Rules exist twice ON DISK by design (`.agents` source → generated `.mdc` here) but never twice IN CONTEXT: Cursor attaches `.mdc` by glob/alwaysApply and ignores the `.agents/rules` sources; Claude Code reads `CLAUDE.md` links and never sees `.cursor/rules`.
- Root `AGENTS.md` + `CLAUDE.md` are symlinks to one file. The Cursor IDE reads only `AGENTS.md` (single load). The headless `agent` CLI reads both at the root — a harmless duplicate of the same ~7 KB in that surface only.
