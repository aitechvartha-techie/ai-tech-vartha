#!/usr/bin/env python3
"""Fill the visual report template with a backtest's results.

Usage:  python3 make_report.py results.json report.html

results.json follows the schema in references/report.md. The output is one self-contained HTML
file (no network calls) that opens offline in any browser. Add ?static to the URL to turn the
animations off (for printing or screenshots).
"""
import json
import pathlib
import sys

REQUIRED = ["title", "idea_text", "run_date", "instrument", "verdict", "stats", "noise", "equity",
            "years", "monthly", "trades_pnl", "costs", "slippage", "cycles", "rule", "sources", "limits"]
VERDICTS = {"fail_floor", "fail_holdout", "survived"}


def check(d):
    missing = [k for k in REQUIRED if k not in d]
    if missing:
        sys.exit(f"results.json is missing: {', '.join(missing)}")
    if d["verdict"].get("code") not in VERDICTS:
        sys.exit(f"verdict.code must be one of {sorted(VERDICTS)}")
    e = d["equity"]
    if not (len(e["dates"]) == len(e["cum"]) == len(e["dd"])):
        sys.exit("equity.dates, equity.cum and equity.dd must have the same length")
    c = d["cycles"]
    dropped = sum(x["n"] for x in c.get("drops", []))
    if c["started"] != c["scored"] + dropped:
        print(f"warning: cycles do not add up ({c['started']} != {c['scored']} + {dropped}); "
              "the report will flag it", file=sys.stderr)
    if any(not s.get("official") for s in d["sources"]):
        print("note: non-official sources are labelled 'user's own risk' in the report", file=sys.stderr)


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    data = json.loads(pathlib.Path(sys.argv[1]).read_text(encoding="utf-8"))
    check(data)
    tpl = (pathlib.Path(__file__).resolve().parent.parent / "assets" / "report-template.html").read_text(encoding="utf-8")
    blob = json.dumps(data, ensure_ascii=False).replace("</", "<\\/")
    out = tpl.replace("/*__REPORT_DATA__*/", blob, 1)
    pathlib.Path(sys.argv[2]).write_text(out, encoding="utf-8")
    print(f"report written: {sys.argv[2]}")


if __name__ == "__main__":
    main()
