---
name: rule-scan
description: Audit a codebase for rules, restrictions, filters, refusals and behaviour changes the owner may never have asked for (often added silently by an AI coding assistant during long sessions). Read-only - reports file + line, what each rule does, and whether it looks intended, then offers to remove only the ones the owner rejects. Use when the user asks to "scan for hidden rules", "audit what Claude/AI added", "find rules I didn't ask for", or "SCAN".
---

# Rule scan

AI coding assistants sometimes add their own rules while working: a filter here, a refusal there, a
feature quietly switched off "to be safe". Each one looked reasonable at the time, but the owner never
asked for it. This skill finds them. It **reports only**; nothing is changed until the owner decides.

## 1. Scope

- Ask which folder or repo to scan if it isn't obvious. Default: the current project, skipping
  `node_modules`, `.venv`, `vendor`, `dist`, `build`, `.git` and other generated or third-party code.
- If git history exists, note which rules arrived in which commit (`git log -S '<snippet>'`) - it helps the
  owner remember whether they asked for it.

## 2. Look for

1. **Instruction files**: `CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, `.cursorrules`, `.cursor/rules/`,
   `.github/copilot-instructions.md`, `.claude/` settings, system prompts and prompt templates in the code.
   Every "never / always / do not / must" line is a candidate.
2. **Input and output filters**: code that blocks, hides, strips, masks, rewrites or skips user input or
   output (keyword lists, regex filters, "sensitive" checks, content moderation calls).
3. **Hard-coded refusals**: early returns, `throw`/`raise` with messages like "not allowed", "cannot",
   "unsafe"; conditions that refuse certain values, users, words or categories.
4. **Silent fallbacks and disabled features**: features behind a flag set to off, `if (false)`,
   commented-out calls, `catch` blocks that swallow errors and return a default, timeouts or limits much
   lower than needed.
5. **Changed defaults**: config values that differ from the library default or from the README, with no
   comment explaining why.

## 3. Report

For each finding give:

| # | File:line | What it does (plain words) | Looks intended? | Why you think so |
|---|---|---|---|---|

- Put the most surprising findings first (things that change what the app does for its users).
- "Looks intended?" = Yes / Unclear / Probably added on its own. Say what the evidence is (a comment, the
  README, a commit message, or nothing).
- Do not pad the list: ordinary validation the app clearly needs (e.g. a required email field) is not a
  finding.
- End with a count: N findings, M look unrequested.

## 4. Fix only on request

- Do **not** change any code during the scan.
- Ask the owner which findings to remove or change. Then change only those, one at a time, and run the
  project's tests or build after each.
- If a rule protects something real (security, data loss, legal), say so plainly before removing it.
