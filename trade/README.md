# 📊 TRADE pack: test your NIFTY / BankNifty idea on past data (Claude skill)

മനസ്സിലുള്ള NIFTY / BankNifty strategy പറഞ്ഞാൽ മതി. ഈ free Claude skill data കണ്ടെത്തി, ഒരേ format-ലാക്കി, buy ആണോ sell ആണോ, strike, stop-loss എല്ലാം ഓരോന്നായി ചോദിച്ച് ഉറപ്പിച്ച്, charges വരെ ചേർത്ത് പഴയ data-യിൽ backtest ചെയ്ത് ഒരു visual report തരും.
(Tell it your NIFTY / BankNifty idea. This free Claude skill finds the data, puts it in one format, asks your exact rule step by step, backtests it on past data after costs, and gives you a visual report.)

From the **AI Tech Vartha** reel on testing a strategy before trading (27 Nov 2026).

> ⚠️ **Historical test only. Not investment advice.** It tests a rule *you* give on *past* data. Past results do not predict future ones. It never connects to a broker and never places trades. SEBI's study found 93% of individual F&O traders lost money in FY22–FY24: test first, and treat even a good result with suspicion.

**See a sample report first:** download [`sample-report.html`](sample-report.html) and open it in your browser (sample data, marked as such).

## What it does
1. **Finds data**: NSE's official AI connector ([NSE MCP](https://www.nseindia.com/nse-mcp)) first, or NSE files you download yourself (it never scrapes NSE). Other public datasets (Kaggle, Hugging Face…) only after you confirm their licence, at your own risk. Your own broker files work too.
2. **Standardises** everything to one format and tells you what was missing or dropped.
3. **Asks your rule** one step at a time: buy or sell, option, expiry, strike, entry, exit, stop-loss, size, costs.
4. **Backtests honestly**: brokerage, STT, slippage; a sealed holdout period it never tunes on; a "luck test" (random trades, 1000 times) your rule must beat.
5. **Visual report**: equity curve, drawdown, year by year, the luck test, costs, and a plain verdict (often "did not pass", and that is a useful answer).

## Install
**claude.ai:** download [`nifty-idea-backtest.zip`](nifty-idea-backtest.zip) → Settings → Capabilities → Skills → upload. Turn on code execution. Then say: *"test my trading idea"*.

**Claude Code** (macOS / Linux / WSL):
```bash
mkdir -p ~/.claude/skills && cd ~/.claude/skills && curl -fsSL -o t.zip https://raw.githubusercontent.com/aitechvartha-techie/ai-tech-vartha/main/trade/nifty-idea-backtest.zip && unzip -o t.zip && rm t.zip
```

**Tips**
- In claude.ai the sandbox may not reach every website. If it can't fetch data, download the files yourself (e.g. NSE bhavcopy from nseindia.com in your browser) and upload them in the chat.
- Minute-level ideas (like a 9:20 entry) need minute data; daily data can't test them. The skill tells you when the data can't test your rule.
- Any re-test counts as another try, and the report says so: many tries make lucky results look real.

The skill ships no data and no strategies. Data you fetch stays with you; don't share or resell it.
