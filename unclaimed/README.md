# 💰 UNCLAIMED pack: find money left in your grandparents' names

അപ്പൂപ്പന്റെയോ അമ്മൂമ്മയുടെയോ പേരിൽ ആരും ചോദിക്കാത്ത bank പണം ഉണ്ടോ? Claude തന്നെ RBI portal-ൽ തിരഞ്ഞു തരും.
(Is there bank money in your grandparents' names that nobody has claimed? Claude searches the RBI portal for you.)

From the **AI Tech Vartha** reel on unclaimed deposits.

In India, money in an account nobody has used for 10 years moves to the RBI's DEA Fund. It is **not lost**:
the holder or the legal heirs can claim it any time. The official search portal is **RBI UDGAM**
(udgam.rbi.org.in, ~30 banks). Insurance, dividends and mutual funds have their own portals
(Bima Bharosa / LIC, IEPF, SEBI MITRA).

| | What | Use it when |
|---|---|---|
| 1 | The skill (Claude Code + Claude in Chrome) | Claude opens the portals, tries every spelling of the name, gives a claim plan |
| 2 | The prompt | Claude in Chrome side panel, or any AI chat (then you search, it guides) |

## 1. The skill

Needs **Claude Code** and the **Claude in Chrome** extension (paid Claude plan).

```bash
mkdir -p ~/.claude/skills/unclaimed-finder && curl -fsSL https://raw.githubusercontent.com/aitechvartha-techie/ai-tech-vartha/main/unclaimed/unclaimed-finder/SKILL.md -o ~/.claude/skills/unclaimed-finder/SKILL.md
```

Then start `claude --chrome` and say: **"find unclaimed money in my grandfather's name"**.
Or download `unclaimed-finder.zip` and upload it in claude.ai → Settings → Capabilities → Skills.

## 2. The prompt

```text
Help me find unclaimed money in India in the name of my <grandfather / grandmother / father>, who I am a legal heir of.
First ask me for: full name and initials, house name, father's or husband's name, date of birth or year,
PAN or other ID if known, old addresses, banks / LIC / shares the family remembers, and whether they have passed away.
Then make a list of every likely spelling of the name (initials before/after, Joseph/Ouseph, married names).
Search RBI UDGAM (udgam.rbi.org.in), each bank's own unclaimed-deposits list for banks not on UDGAM (e.g. Kerala Bank), Bima Bharosa / LIC unclaimed amounts, IEPF and SEBI MITRA with each spelling.
I will type every password, OTP and captcha myself; stop and tell me when one is needed.
For each result say how likely the match is and why, then list the exact documents to claim it at the bank
(nominee case, no-nominee case, succession certificate only if needed). End with a table of results and what was searched.
```

## Stay safe
- You type your own OTP, password and captcha. Never share an OTP with anyone, including an AI chat.
- **No government portal asks for a fee.** Calls about "your grandfather's unclaimed money" asking for money
  or an OTP are scams.
- Search only for yourself or a family member you are a legal heir of.
- UDGAM only finds the money: the claim is made at the bank, with the bank's own form.
