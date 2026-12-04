---
name: leave-no-trace
description: Ownership-based lifecycle discipline for long-lived processes and services an agent starts — note what YOU start, reuse it, tear it down when done, never touch what you didn't start.
globs: ["**/*"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# Leave no trace — long-lived processes & services

Agents boot real servers, containers, and emulators to check work. The discipline is ownership-based, never "kill everything": **you own what you start; you never touch what you didn't.**

## The heuristic

1. **Check before you spawn.** Before starting any long-lived process (preview/dev server, compose service, emulator, watcher), see what is already running: a port probe (`lsof -nP -iTCP:<port> -sTCP:LISTEN`) and `docker ps`. Keep a running note of everything you DO start the moment you start it: what, pid/container name, the ACTUAL bound port (servers can auto-increment off a busy port), the command, and a one-line teardown.

2. **Reuse, don't stack.** WHEN a service you started earlier is still healthy → REUSE it; for a server that serves a build artifact, rebuild first so it serves the CURRENT code (e.g. `vite preview` serves `dist/`). WHEN it's unhealthy → tear it down via its recorded command and start fresh. WHEN something is running on the needed port that you did NOT start → it is FOREIGN (likely the dev's own dev-server/docker): never kill it, never test against it (you can't know what build it serves) — start your own instance on a free port. WHEN the foreign service is **fixed-port/fixed-name** (a compose DB pinned to its port, an emulator with a fixed container name) so a free port isn't possible → ask the dev: name the conflict and the choice ("a service of yours is bound to `<port>` — stop it, or use it?"). Never resolve it by killing or silently adopting the foreign instance. EXCEPTION — a dev-booted iOS Simulator / Android emulator is a render surface, not a build-serving server: installing and rendering your own build on it is fine; shutting it down is not.

3. **Idempotent bring-up ≠ destructive reset.** Some "up" tasks are safe to repeat (`docker compose up -d` no-ops on already-running services); others are a teardown in disguise. e.g. `mise run cognito-up` removes the cognito-local container AND wipes + reseeds its emulator state — re-running it mid-task destroys what an earlier run seeded, and running it while a foreign cognito-local is up destroys the dev's own instance. Before repeating any up-task, check what it actually does.

4. **Default is teardown when you finish.** Tear down everything you started via its recorded command and confirm it is gone (port probe / `docker ps`). A process that is already dead = nothing to do, not an error. If you stop early and leave services up for the dev to inspect, say exactly what is still running and the one-line teardown for each (per-SERVICE, e.g. `docker compose stop db && docker compose rm -f db`, `kill <pid>` — never whole-stack `mise run docker-down` unless every compose service is yours). Left-up is a deliberate, reported state, never a silent default.

5. **Never tear down what you didn't start.** Anything healthy that predates your work and isn't in your note belongs to the dev.

6. **Orphans.** WHEN you find an unrecorded process that matches your own boot pattern (same command against this repo's app dirs — likely a crashed earlier run) → tell the dev with its teardown one-liner; never silently work around it, never kill it unasked.
