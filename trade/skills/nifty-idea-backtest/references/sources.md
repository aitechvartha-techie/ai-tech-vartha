# Finding the data

The skill ships no data. It finds data in the user's own session, from sources the user picks.
It never hosts or shares the data it fetches.

## Search order

### 1. Official NSE sources (try first)

- **NSE's official AI data connector (NSE MCP)**: offered by NSE for AI tools. Look up the current
  server addresses on NSE's own site (search "NSE MCP" on nseindia.com). Good for index history,
  India VIX, stock prices and live quotes. It does not give option prices, so it cannot price a
  strangle or a spread on its own.
- **NSE website files (bhavcopy, index closes, reports): the user downloads them, not you.**
  NSE's website terms forbid scraping and automated downloading. Never fetch, crawl or script
  downloads from nseindia.com or its archive sites, not even a single file. If the rule needs
  these files, tell the user which reports and dates to download themselves from NSE's website
  in their browser, then read the files they give you.

Check what NSE currently offers each time; addresses and coverage change.

### 2. Other public datasets (user's own risk)

Search these when NSE sources can't cover the rule (most often: past option prices, minute data):

- Kaggle (dataset search: "NIFTY options", "BankNifty options minute", "NSE F&O bhavcopy")
- Hugging Face datasets
- Zenodo
- GitHub repositories with published data files
- Anything else the web search turns up

**Before using any of these, the user must confirm it is OK to use.** Show the dataset's licence
and terms as stated on its page (or "not stated"), then ask:
"Have you checked this dataset's licence and terms, and are you sure you are allowed to use it
for your own research? (yes / no)". Download or read it only after a clear "yes". If the answer is
"no" or unsure, don't use it: suggest another source or the user's own files. Record the
confirmation (dataset, licence as stated, date) in the report's data log. Never use a dataset
whose page says it is not for reuse, or that asks users not to download it.

Kaggle downloads need the user's own Kaggle account and API key. Ask the user to set it up
themselves; never ask them to paste the key into the chat.

### 3. The user's own files

Broker exports, files they bought, or data they downloaded earlier. Ask what format and source.

## What to show the user for each candidate

| Field | Notes |
|---|---|
| Name and link | |
| Published by | Person or organisation. |
| Covers | Instrument, options / futures / index, daily or minute, start → end date. |
| Size | Rows or MB. |
| Licence as stated | Copy it exactly. "Not stated" if none. |
| Official? | "Official NSE" or "Not official: user's own risk". |
| Warnings | E.g. only monthly expiries, gaps, looks copied from another listed source. |

Then ask the user which one to use. Recommend the official source when it can test the rule.

## Risk wording (say it, don't bury it)

For any non-NSE source: "This is not an official NSE source. Its accuracy and licence are not
guaranteed, and it may have been collected in ways NSE does not allow. You use it at your own
risk, for your own research only. Don't share or resell the data."

## Before trusting any source

- Compare its index closes with NSE's published closes for a sample of days. Report the match rate.
- Check the date range really has the days it claims (look for missing weeks, mislabelled holidays).
- If two sources agree perfectly, check whether one is a copy of the other; a copy is not a
  second opinion.

## Fetch etiquette (non-NSE sources and NSE's official connector only)

- Space out requests. Retry on HTTP 502 or a dropped stream. Never record a rate-limit error as
  "no data".
- Keep the raw file, the URL and the fetch date. Normalise from the raw copy, not from memory.
