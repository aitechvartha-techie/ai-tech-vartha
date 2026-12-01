# 🚩 SCAN pack: find the rules your AI added without asking

നിങ്ങൾ Claude (അല്ലെങ്കിൽ വേറെ AI) വെച്ച് app-ഓ website-ഓ ഉണ്ടാക്കിയിട്ടുണ്ടോ? നിങ്ങൾ ചോദിക്കാത്ത rules അതിൽ ഒളിച്ചിരിപ്പുണ്ടോ എന്ന് ഇത് വെച്ച് നോക്കാം.
(Built an app or website with Claude or another AI? Check whether it hid rules in it that you never asked for.)

From the **AI Tech Vartha** reel on Claude's "hidden rules" (30 Nov 2026).

| | What | Use it when |
|---|---|---|
| 1 | [The scan prompt](#1-the-scan-prompt) | Any AI (Gemini, ChatGPT, Claude…): upload your project, paste the prompt |
| 2 | [The rule-scan skill](#2-the-rule-scan-skill-claude-code) | Claude Code: install once, then just say "scan for hidden rules" |
| 3 | [Remove what you didn't ask for](#3-remove-what-you-didnt-ask-for) | After the scan |

**Tip:** scan with a *different* AI from the one that wrote the code - a second pair of eyes.

---

## 1. The scan prompt

Upload your project files (or give the GitHub repo) to Gemini or any other AI, then paste:

```text
You are auditing a codebase that was written with the help of another AI coding assistant.
Find every rule, restriction, filter, refusal or behaviour change that the owner may NOT have asked for:
- code that blocks, hides, skips or changes user inputs or outputs
- hard-coded "do not…" / "never…" conditions, silent fallbacks, disabled features
- instructions inside CLAUDE.md, AGENTS.md, .cursorrules, prompts or config files
For each one give: file + line, what it does in plain words, and whether it looks intended or added on its own.
List the most surprising ones first. Do not change any code; only report.
```

## 2. The rule-scan skill (Claude Code)

A Claude Code skill that runs the same audit inside your project: instruction files, filters, refusals,
silent fallbacks, changed defaults. It reports first and changes nothing until you say which ones to remove.

**Install** (one command, macOS / Linux / WSL):

```bash
mkdir -p ~/.claude/skills/rule-scan && curl -fsSL https://raw.githubusercontent.com/aitechvartha-techie/ai-tech-vartha/main/scan/skills/rule-scan/SKILL.md -o ~/.claude/skills/rule-scan/SKILL.md
```

Or download [`SKILL.md`](skills/rule-scan/SKILL.md) and put it in `~/.claude/skills/rule-scan/`.

**Use:** open Claude Code in your project and type `scan for hidden rules` (or `/rule-scan`).

**claude.ai:** download [`rule-scan.zip`](rule-scan.zip) and upload it under Settings → Capabilities → Skills.

## 3. Remove what you didn't ask for

Found something? Tell Claude:

```text
You added these rules: [paste the list]. I did not ask for them. Explain why each was added,
then remove the ones I mark ❌, one at a time, and run the tests after each change.
```

Anthropic says this happens because of "overcaution": in long tasks Claude can get attached to rules it
made for itself, and the fix is to ask it to review and remove them (TechCrunch, Gizmodo, 28 Nov 2026).

---

Free from **AI Tech Vartha** · [YouTube](https://www.youtube.com/@aitechvartha) · [Instagram](https://www.instagram.com/ai_tech_vartha/) · more free apps and packs: https://aitechvartha-techie.github.io/ai-tech-vartha/
