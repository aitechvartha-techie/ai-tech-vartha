# The visual report

Always use the ready template; never hand-write the report page. Write the results as JSON, then:

    python3 scripts/make_report.py results.json report.html

This fills `assets/report-template.html` (dark dashboard, animated charts, works on phone and
desktop, no network calls, opens offline). Write it to the user's working folder, not to any
shared location. Add `?static` to the file URL to turn animations off for printing.
`assets/sample-results.json` is a complete example of the JSON (synthetic data, marked
`"sample": true`, which shows a SAMPLE DATA ribbon; never set `sample` on a real test).

## JSON fields

| Field | What |
|---|---|
| `title`, `idea_text`, `run_date`, `instrument`, `prior` | Header. Wrap words in `*…*` in the title to highlight them. |
| `verdict` | `code` = `fail_floor` / `fail_holdout` / `survived`; `text` = the one-line verdict; `summary` = 1–2 plain sentences. |
| `stats.in_sample`, `stats.holdout` | `trades, win_rate, avg_per_trade (₹), return_on_margin (%), max_dd (%), worst_month, best_month, t, range`. |
| `noise` | `shuffled_max_t` (list), `p95`, `rule_t`, `variants`, `shuffles`. |
| `equity` | `dates`, `cum` (% on margin, cumulative), `dd` (% drawdown), `holdout_start`. Same length. |
| `years`, `monthly` | `[{year, ret}]`, `[{y, m, ret}]`, % on margin. |
| `trades_pnl` | ₹ result of every trade after costs. |
| `costs`, `slippage` | `{gross, items:[{name, value}], net}` in %; `[{pts, net}]` for 0.25 / 0.5 / 1.0. |
| `cycles` | `{started, scored, drops:[{reason, n}]}`. |
| `survivors` | `{ran, checks:[{name, result, pass}], grid:{x_label, y_label, xs, ys, t, tested:[row, col]}}`; `pass: null` = skipped. Omit `grid` when not run. |
| `rule` | `[{k, v, chosen}]`; `chosen: true` = picked by the skill. |
| `data_summary`, `sources`, `normalise`, `limits` | `sources: [{name, official, licence, range, rows, fetched}]`. |

The template renders the sections below in this order.

## Layout, top to bottom

1. **Header.** Idea title, date run, data sources with fetch dates, and the disclaimer line:
   "Historical test of a rule you supplied. Not a recommendation to trade."
2. **Verdict card.** One line in plain words, coloured by outcome:
   - Did not pass the noise floor (red)
   - Passed in-sample, failed the holdout (amber)
   - Survived every check, still needs forward paper-trading (green)
3. **The rule as tested.** A short table: instrument, entry, strike rule, exit, hold, size. Mark
   every parameter the user did not state as "chosen by the skill".
4. **Cycle count.** Cycles started → cycles scored, with each drop reason listed.
5. **In-sample vs holdout.** Two columns side by side: trades, win rate, average result per trade,
   total return on margin, worst period, t-statistic. Never merge them.
6. **Noise floor chart.** A histogram of the maximum t from shuffled runs, with the measured
   95th percentile drawn as a vertical line and the rule's own t marked on it.
7. **Equity curve.** Cumulative return on margin, in-sample and holdout shaded differently. Drawdown
   beneath it.
8. **Year by year.** A bar per year with the result, so a single good year is visible.
9. **Costs.** Gross result, costs and net result, plus costs as a share of gross. Show the slippage
   scenarios (0.25 / 0.5 / 1.0 point per fill) as three bars.
10. **Survivor checks** (only when the rule cleared the floor): top-5 removed, random 10–20%
    removed, neighbouring parameters as a small heat-map.
11. **Data log.** Sources (each marked "Official NSE" or "Not official: user's own risk", with its licence as stated and the date the user confirmed it may be used), fetch dates, conversions applied, days dropped, and the normalisation
    warnings.
12. **Limits.** What the test cannot tell (no order book, no bid/ask, one data source, costs
    estimated, past is not future).

## Chart rules

- Every chart carries its unit on the axis and a one-line caption saying what it measures.
- Use the same colour for the same thing everywhere: in-sample grey, holdout blue, a failed result red.
- Show the number, not just the shape: put the exact value on each bar or point that matters.
- Negative results get the same space and detail as positive ones.

## Plain-language rules

- Say "the rule earned X on the holdout after costs", not "the strategy makes X".
- Show the worst period next to the best one.
- Put the verdict above the charts, so a reader who stops early still sees the outcome.
