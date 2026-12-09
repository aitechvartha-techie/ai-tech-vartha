# Normalising the data

Every source disagrees with the others in silent ways. Normalise to one schema and record every
conversion, so a mismatch is reported rather than hidden.

## Target schema

| Column | Type | Rule |
|---|---|---|
| `ts` | timestamp, IST | Naive IST. Convert any `+05:30` offset to IST, then drop the offset. |
| `trade_date` | date | Exchange trading date, from `ts`. |
| `symbol` | text | Underlying, e.g. `NIFTY`, `BANKNIFTY`. |
| `expiry` | date | Parsed from its own column when the source has one. Never parse it from a symbol name without checking the source's date format. |
| `strike` | number | As published. |
| `option_type` | `CE` / `PE` / `FUT` / `SPOT` | Uppercase. |
| `open`, `high`, `low`, `close` | number | Price per unit, not per lot. |
| `volume` | number | **Contracts** (see Units). |
| `open_interest` | number | Units. |
| `lot_size` | integer | From the exchange lot table for that date (see Lot size). |
| `source` | text | Which source the row came from. |

## Units: the trap that matters

- Minute sources count **volume in units**. The exchange bhavcopy counts **contracts**.
- Open interest is in units in both, so leave it alone.
- Convert minute volume to contracts by dividing by the lot size **for that trading day**.
- Do not hardcode one factor. The NIFTY lot size changed over time (75, then 50, then 25, then 75
  again in our archive), so a fixed factor gives different errors in different years.
- Derive the factor per trading day by comparing the minute source with the bhavcopy for the same
  day. If the ratio doesn't land on a known lot size, report the day and do not guess.

## Lot size

- Take the lot size from the exchange's lot table, per date.
- Where the lot table is missing, use the nearest earlier known value and say so.
- Lot size is needed for both margin and per-lot cost, so a wrong value changes the result.

## Expiry

- Weekly and monthly expiries must come from the data itself, not from the calendar.
- Some sources do not name the expiry in the symbol. In that case the expiry comes from the file's
  directory, and the source may cover only monthly expiries. Check before using it for weekly work.
- Check the date format in the symbol: `DD-MMM-YY` is not the same as `YY-MMM-DD`. An example from our
  own work: a symbol that reads as 2020 can be 2021.

## Settlement and price traps

- **Settle price can be zero** in some years. On expiry day, value the option at intrinsic value
  against the index close instead.
- **Underlying price is often missing.** Recover the forward by put-call parity:
  `F = C − P + K`, using the median over near-the-money strikes where both legs traded.
- **0DTE needs intraday data.** On expiry day the daily close is the settlement, so daily bars
  cannot test a same-day rule.

## Validation before any test

- Row counts per day and per source; flag days with far fewer rows than the median.
- Duplicate `(ts, symbol, expiry, strike, option_type)` keys: report and drop, never silently.
- Price sanity: `low ≤ open, close ≤ high`; no negative prices; no zero volume on a liquid strike
  during market hours without a note.
- Compare the index close from the normalised data with the NSE index close for the same day.
  Report any day where they differ.
- Keep a log: source, URL, fetch date, rows in, rows out, conversions applied, days dropped and why.
