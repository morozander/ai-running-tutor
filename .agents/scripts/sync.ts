#!/usr/bin/env tsx
/**
 * Sync .agents/ (single source of truth) to tool-specific adapters:
 *   - .cursor/rules/<flat-name>.mdc        (Cursor-compatible MDC files)
 *   - CLAUDE.md, AGENTS.md                 (symlink → .agents/AGENTS.md)
 *   - <package>/CLAUDE.md, AGENTS.md       (symlink → .agents/packages/<package>.md)
 *   - .claude/skills/<name>                (symlink → .agents/skills/<name>)
 *   - .claude/commands/<name>.md,
 *     .cursor/commands/<name>.md           (symlink → .agents/commands/<name>.md)
 *   Cursor loads .agents/skills/ natively, so skills are linked for Claude Code only.
 *
 * Usage:
 *   pnpm sync          # write outputs
 *   pnpm sync --check  # exit 1 if any output differs from source (CI use)
 */

import { promises as fs } from 'node:fs';
import * as path from 'node:path';
import { fileURLToPath } from 'node:url';
import matter from 'gray-matter';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const REPO_ROOT = path.resolve(__dirname, '..', '..');
const AGENTS_DIR = path.join(REPO_ROOT, '.agents');
const CURSOR_RULES_DIR = path.join(REPO_ROOT, '.cursor', 'rules');

// Adapter dirs that mirror a .agents/ source dir via per-entry symlinks.
// `kind: 'dir'` links sub-directories (skills), `kind: 'md'` links *.md files.
const LINKED_DIRS: Array<{ source: string; kind: 'dir' | 'md'; targets: string[] }> = [
  { source: 'skills', kind: 'dir', targets: ['.claude/skills'] },
  { source: 'commands', kind: 'md', targets: ['.claude/commands', '.cursor/commands'] },
];

const PACKAGE_SYMLINKS: Array<{ pkg: string; source: string }> = [
  { pkg: 'backend', source: '.agents/packages/backend.md' },
  { pkg: 'frontend', source: '.agents/packages/frontend.md' },
  { pkg: 'mobile', source: '.agents/packages/mobile.md' },
  { pkg: 'iaac', source: '.agents/packages/iaac.md' },
];

type RuleFrontmatter = {
  name: string;
  description: string;
  globs?: string[] | string;
  alwaysApply?: boolean;
  applies_to?: string[];
  priority?: 'low' | 'normal' | 'high';
};

const isCheck = process.argv.includes('--check');
let mismatchCount = 0;

async function main() {
  await syncCursorRules();
  await syncRootSymlink();
  await syncPackageSymlinks();
  await syncLinkedDirs();

  if (isCheck && mismatchCount > 0) {
    console.error(`\n${mismatchCount} file(s) out of sync. Run \`pnpm sync\` to regenerate.`);
    process.exit(1);
  }
  console.log(isCheck ? '\nAll outputs in sync.' : '\nSync complete.');
}

// ─── Cursor rules ──────────────────────────────────────────────────────────

async function syncCursorRules() {
  const rules = await collectRules(path.join(AGENTS_DIR, 'rules'));

  await ensureDir(CURSOR_RULES_DIR);
  const expectedFiles = new Set<string>();

  for (const rule of rules) {
    if (rule.appliesToCursor === false) continue;

    const mdcContent = renderCursorMdc(rule);
    const mdcPath = path.join(CURSOR_RULES_DIR, `${rule.flatName}.mdc`);
    await writeOrCheck(mdcPath, mdcContent);
    expectedFiles.add(`${rule.flatName}.mdc`);
  }

  // Remove .mdc files that no longer have a source
  const existingFiles = await fs.readdir(CURSOR_RULES_DIR).catch(() => []);
  for (const file of existingFiles) {
    if (file.endsWith('.mdc') && !expectedFiles.has(file)) {
      const filePath = path.join(CURSOR_RULES_DIR, file);
      if (isCheck) {
        console.error(`✗ Stale file (would be removed): .cursor/rules/${file}`);
        mismatchCount++;
      } else {
        await fs.unlink(filePath);
        console.log(`  removed .cursor/rules/${file}`);
      }
    }
  }
}

type CollectedRule = {
  flatName: string;
  category: string;
  description: string;
  globs: string;
  alwaysApply: boolean;
  appliesToCursor: boolean;
  body: string;
};

async function collectRules(rulesDir: string): Promise<CollectedRule[]> {
  const categories = await fs.readdir(rulesDir);
  const rules: CollectedRule[] = [];

  for (const category of categories) {
    const categoryDir = path.join(rulesDir, category);
    const stat = await fs.stat(categoryDir);
    if (!stat.isDirectory()) continue;

    const files = await fs.readdir(categoryDir);
    for (const file of files) {
      if (!file.endsWith('.md')) continue;
      const filePath = path.join(categoryDir, file);
      const raw = await fs.readFile(filePath, 'utf8');
      const parsed = matter(raw);
      const fm = parsed.data as RuleFrontmatter;

      if (!fm.name) {
        throw new Error(`Missing 'name' in frontmatter: ${filePath}`);
      }

      const flatName = makeFlatName(category, fm.name);
      const appliesTo = fm.applies_to ?? ['cursor', 'claude'];

      rules.push({
        flatName,
        category,
        description: fm.description ?? '',
        globs: normalizeGlobs(fm.globs),
        alwaysApply: fm.alwaysApply ?? false,
        appliesToCursor: appliesTo.includes('cursor'),
        body: rebaseRelativeLinks(parsed.content.trim(), categoryDir, CURSOR_RULES_DIR),
      });
    }
  }

  return rules;
}

// Markdown links in a rule are written relative to its source file; the .mdc
// copy lives in .cursor/rules/, so rewrite each relative target to stay valid.
function rebaseRelativeLinks(markdown: string, fromDir: string, toDir: string): string {
  return markdown.replace(/\]\(([^)\s]+)\)/g, (match, href: string) => {
    if (/^([a-z][a-z0-9+.-]*:|#|\/)/i.test(href)) return match;
    const [target = '', anchor] = href.split('#', 2);
    const rebased = path.relative(toDir, path.resolve(fromDir, target)).split(path.sep).join('/');
    return `](${rebased}${anchor === undefined ? '' : `#${anchor}`})`;
  });
}

function makeFlatName(category: string, name: string): string {
  // _shared/kebab-case → kebab-case
  // backend/architecture → backend-architecture  (already has "backend-" prefix in name? avoid double)
  if (category === '_shared') return name;
  if (name.startsWith(`${category}-`)) return name;
  return `${category}-${name}`;
}

function normalizeGlobs(globs: string[] | string | undefined): string {
  if (!globs) return '';
  if (typeof globs === 'string') return globs;
  return globs.join(',');
}

function renderCursorMdc(rule: CollectedRule): string {
  const lines: string[] = ['---'];
  lines.push(`description: ${rule.description}`);
  if (rule.globs) lines.push(`globs: ${quoteIfNeeded(rule.globs)}`);
  lines.push(`alwaysApply: ${rule.alwaysApply}`);
  lines.push('---');
  lines.push('');
  lines.push(rule.body);
  lines.push('');
  return lines.join('\n');
}

function quoteIfNeeded(value: string): string {
  // Cursor accepts comma-separated globs; quote only if it contains special YAML chars
  if (/[:#{}\[\]&*!|>%@`]/.test(value)) {
    return `"${value.replace(/"/g, '\\"')}"`;
  }
  return value;
}

// ─── Root symlink: CLAUDE.md → .agents/AGENTS.md ──────────────────────────

async function syncRootSymlink() {
  const target = path.join(REPO_ROOT, 'CLAUDE.md');
  const source = '.agents/AGENTS.md';
  await ensureSymlink(target, source);

  const agentsTarget = path.join(REPO_ROOT, 'AGENTS.md');
  await ensureSymlink(agentsTarget, source);
}

// ─── Per-package symlinks: <pkg>/CLAUDE.md → .agents/packages/<pkg>.md ────

async function syncPackageSymlinks() {
  for (const { pkg, source } of PACKAGE_SYMLINKS) {
    const pkgDir = path.join(REPO_ROOT, pkg);
    const exists = await fs.access(pkgDir).then(() => true).catch(() => false);
    if (!exists) continue;

    const target = path.join(pkgDir, 'CLAUDE.md');
    const agentsTarget = path.join(pkgDir, 'AGENTS.md');
    // Relative path from the symlink location → source
    const relativeSource = path.relative(pkgDir, path.join(REPO_ROOT, source));
    await ensureSymlink(target, relativeSource);
    await ensureSymlink(agentsTarget, relativeSource);
  }
}

// ─── Skills / agents / commands: per-entry symlinks into tool dirs ─────────

async function syncLinkedDirs() {
  for (const { source, kind, targets } of LINKED_DIRS) {
    const sourceDir = path.join(AGENTS_DIR, source);
    const entries = await fs.readdir(sourceDir, { withFileTypes: true }).catch(() => []);
    const names = entries
      .filter((e) => (kind === 'dir' ? e.isDirectory() : e.isFile() && e.name.endsWith('.md')))
      .map((e) => e.name);

    for (const target of targets) {
      const targetDir = path.join(REPO_ROOT, target);
      if (names.length > 0 && !isCheck) await ensureDir(targetDir);

      for (const name of names) {
        const relativeSource = path.relative(targetDir, path.join(sourceDir, name));
        await ensureSymlink(path.join(targetDir, name), relativeSource);
      }

      await removeStaleSymlinks(targetDir, new Set(names));
    }
  }
}

// Remove symlinks in an adapter dir whose source no longer exists. Real files are left alone.
async function removeStaleSymlinks(dir: string, expected: Set<string>) {
  const entries = await fs.readdir(dir, { withFileTypes: true }).catch(() => []);
  for (const entry of entries) {
    if (!entry.isSymbolicLink() || expected.has(entry.name)) continue;
    const linkPath = path.join(dir, entry.name);
    if (isCheck) {
      console.error(`✗ Stale symlink (would be removed): ${path.relative(REPO_ROOT, linkPath)}`);
      mismatchCount++;
    } else {
      await fs.unlink(linkPath);
      console.log(`  removed ${path.relative(REPO_ROOT, linkPath)}`);
    }
  }
}

// ─── Filesystem helpers ────────────────────────────────────────────────────

async function ensureDir(dir: string) {
  await fs.mkdir(dir, { recursive: true });
}

async function writeOrCheck(filePath: string, content: string) {
  const existing = await fs.readFile(filePath, 'utf8').catch(() => null);
  if (existing === content) return;

  if (isCheck) {
    console.error(`✗ Out of sync: ${path.relative(REPO_ROOT, filePath)}`);
    mismatchCount++;
    return;
  }

  await ensureDir(path.dirname(filePath));
  await fs.writeFile(filePath, content);
  console.log(`  wrote ${path.relative(REPO_ROOT, filePath)}`);
}

async function ensureSymlink(target: string, source: string) {
  const existingLink = await fs.readlink(target).catch(() => null);
  if (existingLink === source) return;

  // If existing path is a regular file (not a symlink), refuse to clobber.
  const stat = await fs.lstat(target).catch(() => null);
  if (stat && !stat.isSymbolicLink()) {
    if (isCheck) {
      console.error(`✗ Not a symlink (would be replaced): ${path.relative(REPO_ROOT, target)}`);
      mismatchCount++;
      return;
    }
    throw new Error(
      `Refusing to overwrite non-symlink: ${target}. Remove it manually if intentional.`,
    );
  }

  if (isCheck) {
    console.error(`✗ Symlink out of sync: ${path.relative(REPO_ROOT, target)} → ${source}`);
    mismatchCount++;
    return;
  }

  if (stat) await fs.unlink(target);
  await fs.symlink(source, target);
  console.log(`  symlinked ${path.relative(REPO_ROOT, target)} → ${source}`);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
