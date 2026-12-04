---
name: unclaimed-finder
description: Finds unclaimed money in India left in the name of a family member (grandparents, parents, yourself) - old bank deposits on RBI UDGAM, insurance (Bima Bharosa / LIC), unpaid dividends and shares (IEPF), forgotten mutual funds (SEBI MITRA) - by searching the official portals in the browser with Claude in Chrome, trying every spelling of the name, then lists what was found and the exact papers to claim it. Use when the user asks to "find unclaimed money", "check grandfather's old bank account", "UDGAM search", "unclaimed deposit", "DEA fund", or "UNCLAIMED".
---

# Unclaimed money finder (India)

Money in a bank account nobody has used for 10 years goes to the RBI's DEA Fund. It is **not lost**: the
account holder or their legal heirs can claim it at any time, with interest where it applies. The same is
true of old insurance payouts, dividends and mutual fund units. This skill searches the official portals,
tries every likely spelling of the name, and ends with a claim plan.

**Claude searches; the user stays in control.** The user types every password, OTP and captcha. Claude
never solves a captcha, never asks for an OTP in chat, and never logs in with someone else's number.

## 0. Before starting

- Needs **Claude in Chrome** (the browser extension). If browser tools are not available, switch to
  *manual mode*: give the user the name list and portal steps from below, let them search, and continue from
  step 4 with what they paste back.
- Ask who the person is to the user. Search only for **yourself or a family member you are a legal heir
  of**. If it is a stranger, stop.
- Say once: no government portal ever asks for a fee; anyone calling about "your grandfather's unclaimed
  money" and asking for money or an OTP is a scammer.

## 1. Collect details (ask in one message)

1. Full name as it might appear in bank records, plus initials, house name, father's / husband's name.
2. Date of birth (even the year helps), PAN, voter ID, passport or driving licence number if known.
3. Old addresses (village, town, PIN) and roughly when they lived there.
4. Banks, insurers (LIC?), companies whose shares they held, if anyone remembers.
5. Whether the person has passed away, and roughly when.

Keep these only in this chat. Do not write PAN or ID numbers into files.

## 2. Build the name list

Old records are full of spelling variations. Make a list (show it to the user, let them add/remove):
- Initials before and after: `K. Joseph`, `Joseph K`, `Joseph Kurian`, `K J Joseph`.
- Common spelling pairs: Ouseph/Joseph, Mathai/Mathew/Mathews, Thoma/Thomas, Varghese/Verghese/Varkey,
  Kunjumon/Kunju Mon, Narayanan/Narayan, Sreedharan/Sridharan, Lakshmi/Laxmi, Mohammed/Muhammad/Mohd.
- Women: maiden name, married name, with husband's name (`Mary Joseph`, `Mary w/o Joseph`).
- With and without house name, Mr/Smt/Late, double letters (`Ammini`/`Amini`).
Start with the 3–5 most likely; widen only if nothing is found.

## 3. Search the portals (Claude in Chrome)

Open each portal in a new tab. When a login, OTP or captcha appears, pause and tell the user exactly what
to type, then continue after they say done.

### 3a. RBI UDGAM: bank deposits (main one)
- `https://udgam.rbi.org.in` → Register (mobile, name, password, captcha, OTP) or Login (mobile, password,
  captcha, OTP). The **user** registers with **their own** mobile number.
- Search as Individual: account holder name + bank(s) + one of PAN / voter ID / driving licence / passport
  / date of birth; if none is known, the address.
- Covers about 30 banks (around 90% of the DEA Fund by value, per RBI). Select all banks if the form
  allows, else go bank by bank, starting with the ones the family remembers.
- PAN alone is not a search: the name is always needed. Old accounts (opened before PAN was common) often
  have no PAN on record, so a PAN search can miss them: always also try date of birth and the old address.
- **Claude never types the PAN (or any ID number):** ask the user to type it into the PAN box themselves.
  Claude can then click Search for each name.
- What worked in testing (Dec 2026): **name + PAN** alone, and **name + place** (village or house name +
  state). Adding the date of birth to a PAN search, or name + date of birth alone, often gives
  "Your search returned too many records". That popup means *no answer*, not "no record": the result
  table underneath still says 0 entries, so check for the popup before reporting.
- Name + place searches match names loosely (a search for Ouseph also returns every Joseph). Use the results'
  own "Search Place" and name filter boxes to narrow them, and open each row (›) to see the address and
  the UDRN reference.
- Some banks often fail to answer ("Below banks could not respond…", link under the results; in Dec 2026:
  Canara, ICICI, UCO, IndusInd, Bank of Maharashtra). Open that link every time, list the failed banks in
  the report, and retry them later with only those banks selected.
- Run each name variant with each identifier you have. Record every hit: bank, name as shown, branch /
  address shown, reference number. Do not invent fields the portal didn't show.
- UDGAM only **finds**; the claim is made at the bank.

### 3b. Insurance: Bima Bharosa (IRDAI) and LIC
- `https://bimabharosa.irdai.gov.in` lists links to each insurer's unclaimed-amount enquiry page.
- LIC (the most common for older people): `https://licindia.in/unclaimed-amounts-of-policyholders`
  (opens a form on merchant.licindia.in). Needs any two of policy number / name / date of birth / PAN;
  name + date of birth needs no login. The name must match LIC's record closely, so try each variant.

### 3c. Shares and dividends: IEPF
- `https://www.iepf.gov.in` → "New Search Facility". As of Dec 2026 it sends you to an **MCA account
  login**: creating that account is the user's decision (ask first; they set the password).

### 3d. Mutual funds: SEBI MITRA
- SEBI MITRA: `https://app.mfcentral.com/links/mitra` (MF Central, run by CAMS + KFintech). It starts
  with a PAN box, so the **user types the PAN**; an OTP may follow.

Shortcut: the government's `https://www.unclaimedassetsportal.in` ("Your Money Your Right") is just a
page of links to UDGAM, Bima Bharosa, MITRA and IEPF: handy to show the user, but no search of its own.

### 3e. Banks NOT on UDGAM: each bank's own list
UDGAM covers about 30 banks (its home page shows the list), not all. RBI requires **every bank** to publish,
on its own website, the names and addresses of holders of accounts inactive for 10+ years, with a name
search ("Find") option. So for every bank the family mentions that is not on UDGAM's list:
- Web-search `<bank name> unclaimed deposits list` and open the bank's own page (on its official domain,
  usually `*.bank.in`); never a third-party site.
- Search each name variant there. Many banks publish PDFs or Excel files per branch or district: open the
  ones for the old addresses and search inside them.
- **CSB Bank** (not on UDGAM): `https://csbitsmprod.service-now.com/dp` (linked from csb.bank.in; search
  by account name + address, no login).
- Kerala examples: **Kerala Bank** (`https://kerala.bank.in/unclaimd_deposits_policy.php`, lists by
  district), Kerala Gramin Bank, district / urban co-operative banks, and the bank's own page for Federal
  Bank, South Indian Bank, CSB, Dhanlaxmi if UDGAM found nothing.
- If the family doesn't remember the bank, ask which banks had branches near each old address and check
  those.

Not covered by any of these: service co-operative societies (they are not banks) and post office savings
(unclaimed ones go to a different government fund). For those, the family has to ask the society or post
office directly; tell the user this plainly.

If a site is down, changes its layout or blocks the search, say so plainly and give the user the manual
steps; do not keep retrying.

## 4. Check the hits

For each result, mark it **Likely / Possible / Unlikely** and say why: matching name spelling, the branch
near an old address, matching date of birth, the right period. Ask the user to confirm with family
memories (passbooks, old letters, the branch they used). Never claim a match is certain.

## 5. Claim plan (per hit)

Tell the user to visit the bank (ask at the branch shown, or any branch of that bank) with:

**If the account holder is alive (the user themself or the grandparent):** claim form, KYC (Aadhaar /
PAN, photo), any proof of the old account (passbook, cheque book, FD receipt) if available.

**If the account holder has died:**
- Bank's claim form for deceased customers, death certificate, claimant's KYC.
- **Nominee or joint holder exists:** the bank should not ask for a succession certificate.
- **No nominee:** RBI's 2025 claim-settlement directions (in force by 31 March 2026) give a simpler route
  below a threshold (reported as ₹15 lakh for commercial banks, ₹5 lakh for co-operative banks): usually an
  affidavit / indemnity and no-objection letters from the other legal heirs instead of a succession
  certificate. Above it, the bank may ask for a succession certificate, letters of administration or
  probate. Thresholds and forms vary by bank: tell the user to confirm at the branch.
- Interest: where applicable, it is paid along with the deposit.

Offer to draft: the claim cover letter, the no-objection letter for other heirs, and a list of every
heir's documents. For insurance, IEPF and MITRA hits, give that body's own claim steps from the portal's
help page (IEPF uses form IEPF-5; LIC claims go to the servicing branch).

## 6. Report

End with one table:

| # | Where (portal / bank / insurer) | Name as shown | Match | Next step | Documents |
|---|---|---|---|---|---|

Then: which names were searched on which portals with no result (so the family knows what is already
checked), and the scam warning again. If nothing was found, say so plainly and suggest asking the old
branches directly, since UDGAM covers most but not every bank.
