---
name: figma-usage
description: How to use the Figma MCP without hitting View-seat rate limits — fetch once, cache, bake tokens into the design system.
globs:
alwaysApply: false
applies_to: [claude, cursor]
priority: 50
---

# Figma usage & rate-limit avoidance

The remote Figma MCP is rate-limited (View seats have a low tool-call cap). Treat calls as scarce.

## Server selection — remote primary (navigable), local fallback (user-assisted)

The agent must observe MANY frames across MULTIPLE pages (anchor + siblings + cross-page references) and sometimes search the design — which the URL/node-id remote server supports and the selection-only local server cannot. So:

- **Primary: `figma` (remote `mcp.figma.com`).** Navigate by URL/node-id across pages, list a file's pages/frames, `search_design_system`, and fetch any frame's `get_metadata` / `get_screenshot` / `get_variable_defs`. On a paid **Dev/Full seat (Pro+)** the quota is workable (~200/day) — this is how the agent explores the whole design. Still apply cache + fetch-once + backoff (below).
- **Fallback: `figma-desktop` (local `http://127.0.0.1:3845/mcp`).** No remote quota, but reads ONLY the desktop app's **CURRENT SELECTION** — it cannot navigate or search. Use it when the remote is unreachable/exhausted, or for a high-fidelity render of one specific frame. Because it's selection-based, the agent **PROMPTS the dev**: *"Select `<frame>` in the Figma desktop app (Dev Mode) and reply when ready,"* then reads `get_metadata`/`get_screenshot`/`get_variable_defs` on the selection. Iterate once per frame the agent still needs.
- Record which server(s) were used in `figma/_status.json` inside the cache folder.

## Rules

1. **Fetch once per feature, cache, read from cache everywhere else.**
   The first piece of work that needs the design calls the Figma MCP and caches everything: frame metadata, screenshots (`.png`), and variables/tokens in `.scratch/<feature>/figma/`. Later work reads that cache. Pull a frame live only when the cache is missing/stale/insufficient for a real comparison — one targeted pull per missing frame, under the same rate-limit discipline below, never a broad re-crawl.

2. **Two-pass, scope-gated fetching.** Do a cheap metadata/thumbnail pass to choose the frame set; confirm the frame set with the dev; only THEN spend screenshot/variable calls, and only on confirmed frames. Never pull full data for frames the dev drops.

3. **Bake design tokens into code (the biggest lever).** When the design-system foundation is built, EXPORT the Figma variables/styles into committed code — mobile `src/constants/theme.ts`, frontend `@theme inline`. After that, feature issues reference the committed tokens and need ~zero Figma token calls — at most one screenshot of the new screen to compare against.

4. **Batch + minimize.** Request multiple node IDs per call where supported. Pull global variables once (they're stable), not per-frame.

5. **Backoff on 429 / rate-limit.** Exponential backoff (5s / 15s / 45s, ≤3 tries). If still capped: save the partial cache, set `figma_status: "partial-ratelimited"`, and surface it as a human-blocker (clear the limit or upgrade the seat). Never spin.

6. **Local export fallback.** If the MCP is unavailable or capped, a designer can export the frames (PNG + a tokens JSON) into `.scratch/<feature>/figma/` by hand; the cache is consumed identically.

7. **Depicted vs inferred — record which, never silently invent.** A state/screen an acceptance criterion asserts but no cached frame DEPICTS may be built from the **exact wording in the issue or spec** (e.g. an error message string from an edge-case) — but record it as **inferred** (checked against the issue, not against Figma) in the issue's notes, so it isn't later mistaken for a clean Figma match. WHEN neither a frame nor an exact spec exists for a state an AC needs, that's a design gap to raise with the dev, not something to invent.

## Why

A capped Figma MCP blocked a design-system build in an early run. Caching + token-baking turns `N × (frames × 3)` calls per feature into a one-time cost, and removes Figma from the hot path of later work.
