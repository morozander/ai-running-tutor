#!/usr/bin/env bash
# setup-claude.sh — One-shot local onboarding (toolchain, per-app .env files, plugins, MCP).
#
# What it does:
#   1. Verifies prerequisites (node, pnpm, claude CLI)
#   2. Activates the pinned toolchain and installs .agents/scripts deps
#   3. Explains Figma MCP auth
#   4. Copies per-app .env.example files
#   5. Prints next-steps for the dev to do inside Claude Code
#
# Idempotent — re-run any time. Steps that are already done are skipped.

set -euo pipefail

readonly REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ─── pretty output ─────────────────────────────────────────────────────────

GREEN=$'\033[0;32m'
YELLOW=$'\033[0;33m'
RED=$'\033[0;31m'
BOLD=$'\033[1m'
RESET=$'\033[0m'

step()    { echo "${BOLD}==> $*${RESET}"; }
ok()      { echo "  ${GREEN}✓${RESET} $*"; }
warn()    { echo "  ${YELLOW}!${RESET} $*"; }
fail()    { echo "  ${RED}✗${RESET} $*" >&2; }

# ─── prereqs ───────────────────────────────────────────────────────────────

check_prereqs() {
  step "Checking prerequisites"

  local missing=0

  if ! command -v node >/dev/null 2>&1; then
    fail "node not found. Install Node 20+ via mise: mise install node@22"
    missing=1
  else
    local v; v=$(node --version)
    ok "node $v"
  fi

  if ! command -v pnpm >/dev/null 2>&1; then
    fail "pnpm not found. Install via mise: mise install pnpm@9"
    missing=1
  else
    local v; v=$(pnpm --version)
    ok "pnpm $v"
  fi

  if ! command -v claude >/dev/null 2>&1; then
    warn "claude CLI not found. The workflow runs in Claude Code (IDE extension or desktop). CLI is optional but helpful for /plugin and /mcp commands."
  else
    ok "claude CLI present"
  fi

  if ! command -v jq >/dev/null 2>&1; then
    warn "jq not found — required by the infra scripts. 'mise install' provides it (declared in mise.toml)."
  else
    ok "jq present"
  fi

  if (( missing )); then
    fail "Install the missing tools and re-run."
    exit 1
  fi
}

# ─── toolchain (mise) ────────────────────────────────────────────────────────

activate_toolchain() {
  step "Pinned toolchain (mise)"

  if ! command -v mise >/dev/null 2>&1; then
    warn "mise not found. Install it (https://mise.run) and re-run — it pins the toolchain in mise.toml (node, pnpm, flutter, terraform, terragrunt, aws-cli, lefthook, uv, jq, …)."
    return
  fi

  mise trust >/dev/null 2>&1 || true
  if mise install; then
    ok "Toolchain installed (see mise.toml [tools])"
  else
    warn "mise install reported issues — review the output above."
  fi

  # corepack activates the pinned pnpm so a stray pnpm on PATH can't be used by mistake
  corepack enable >/dev/null 2>&1 || true

  local nv pv
  nv=$(mise exec -- node --version 2>/dev/null || echo '?')
  pv=$(mise exec -- pnpm --version 2>/dev/null || echo '?')
  ok "node $nv / pnpm $pv (expected v22.22.x / 9.15.x)"
  if [[ "$nv" != v22.22.* || "$pv" != 9.15.* ]]; then
    warn "Your shell may not be using mise. Add the activation hook: eval \"\$(mise activate zsh)\"  (or bash)"
  fi
}

# ─── Figma ─────────────────────────────────────────────────────────────────

setup_figma_auth() {
  step "Figma Remote MCP"

  ok "Figma remote MCP requires no token here — auth happens via OAuth in Claude Code on first use."
  ok "When you run /mcp in Claude Code, it will prompt you to log in to Figma in your browser."
  ok "No Dev Mode seat or paid plan required — works on all Figma plans."
}

# ─── apps .env ─────────────────────────────────────────────────────────────

setup_app_env_files() {
  step "Per-app .env files"

  for app in backend frontend; do
    local example="$REPO_ROOT/$app/.env.example"
    local target="$REPO_ROOT/$app/.env"

    if [[ ! -f "$example" ]]; then continue; fi
    if [[ -f "$target" ]]; then
      ok "$app/.env exists (skipped)"
      continue
    fi
    cp "$example" "$target"
    ok "Created $app/.env from .env.example (fill in values from password manager)"
  done
}

# ─── .agents/scripts deps ──────────────────────────────────────────────────

setup_agents_scripts() {
  step "Installing .agents/scripts deps and syncing adapters"

  if [[ ! -d "$REPO_ROOT/.agents/scripts/node_modules" ]]; then
    (cd "$REPO_ROOT/.agents/scripts" && pnpm install)
  fi
  (cd "$REPO_ROOT/.agents/scripts" && pnpm sync >/dev/null)
  ok "Adapters synced from .agents/ (re-run any time: mise run agents:sync)"
}

# ─── final ─────────────────────────────────────────────────────────────────

print_next_steps() {
  step "Next steps"

  cat <<EOF

  1. In Claude Code:
     - Trust the workspace
     - Trust the 'claude-plugins-official' marketplace when prompted
     - Install the project plugins when prompted (or run explicitly), then /reload-plugins:
         /plugin install superpowers@claude-plugins-official
         /plugin install typescript-lsp@claude-plugins-official       # LSP code-intelligence
         /plugin install security-guidance@claude-plugins-official    # in-session security review
         /plugin install playwright@claude-plugins-official           # browser automation
     - /mcp  → figma + figma-desktop are already enabled in committed settings.json:
         figma  → OAuth prompt in browser on first use (no token needed here)
         aws-mcp (read-only AWS) is opt-in: needs uvx (mise) and an AWS SSO login

  2. Try it:
       /ask-matt

  To re-run setup any time:
      ./scripts/setup-claude.sh

EOF
}

# ─── main ──────────────────────────────────────────────────────────────────

main() {
  echo
  step "Claude setup"
  echo

  check_prereqs
  activate_toolchain
  setup_agents_scripts
  setup_figma_auth
  setup_app_env_files
  print_next_steps

  echo
  ok "Setup complete."
}

main "$@"
