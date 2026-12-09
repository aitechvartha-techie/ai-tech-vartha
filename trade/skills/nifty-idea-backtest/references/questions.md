# Strategy questions (Stage 3)

Ask one group at a time, in this order. Offer numbered choices with a default; accept "you decide".
Skip a question when an earlier answer already settles it (e.g. no strike question for the index).
After each group, repeat back the answer in one line and ask "Correct?".

## 1. Direction — buy or sell?

"Do you want to **buy** or **sell**?"
1. Buy (pay a premium; loss is limited to what you paid)
2. Sell (collect a premium; loss can be much larger than the premium, needs more margin)
3. Both legs / a spread (e.g. buy one, sell another)

If they pick sell, say once: "Selling options can lose more than you collect. The test will use
selling margin." If they pick a spread, ask Questions 2–4 for each leg.

## 2. What to trade

1. Call (CE) — benefits if the price goes up
2. Put (PE) — benefits if the price goes down
3. Both a call and a put (straddle / strangle)
4. Futures
5. The index itself (no options)

## 3. Which expiry

1. Nearest weekly expiry (default)
2. Next week
3. Monthly expiry
4. Only on expiry day (0DTE)

Check the data actually has that expiry type (some datasets only carry monthly expiries).

## 4. Which strike

1. ATM — strike nearest the current price (default)
2. A fixed distance away: how many points or steps? (e.g. 100 points OTM)
3. By premium: the strike whose price is closest to ₹X
4. By delta (only if the data allows computing it)

## 5. When to enter

- Time of day (e.g. 9:20) — needs minute data. Daily data allows only "at open" or "at close".
- Which days: every day, only expiry day, only certain weekdays, only after a certain event?

## 6. Entry condition (optional)

"Is there a condition before entering, or every day?"
1. Every eligible day (default)
2. Only when a condition is true — describe it (e.g. India VIX above 15, gap-up open over 0.5%,
   price above the 20-day average). Make sure the condition uses only information available
   **before** the entry time.

## 7. Exit

1. At a fixed time (e.g. 15:15)
2. At expiry
3. After N days
4. When the stop-loss or target hits (asked next), otherwise at a fixed time

## 8. Stop-loss and target

- Stop-loss: none / % of premium (e.g. 30%) / points / index level.
- Target: none / % of premium / points.
- With daily data, say that stops are checked only on the day's high/low, so the exact fill is
  unknown, and the test assumes the worse case when both stop and target fall inside one day.

## 9. Position size

1. 1 lot every trade (default)
2. A fixed amount of capital (₹X) — ask for it, and the margin assumption for selling
3. Fixed risk per trade (₹X loss at the stop)

## 10. Costs

1. Standard estimate: brokerage + STT + exchange charges + slippage (default)
2. The user's own broker charges — ask for them

## Confirm

Show the full rule as one table (direction, instrument, expiry, strike, entry time, condition,
exit, stop, target, size, costs), mark every "chosen by the skill" item, and ask:
"Shall I test exactly this?" Run only after a yes.
