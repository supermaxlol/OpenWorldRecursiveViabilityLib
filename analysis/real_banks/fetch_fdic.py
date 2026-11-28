"""Download FDIC failures + quarterly financials (2001Q1-2026Q2) to data/. Public API, no key."""
import json, os, sys, time, urllib.request, csv, gzip
B = "https://api.fdic.gov/banks"
os.makedirs("data", exist_ok=True)
def get(url):
    for i in range(5):
        try:
            with urllib.request.urlopen(url, timeout=120) as r: return json.load(r)
        except Exception as e:
            print("retry", i, e, file=sys.stderr); time.sleep(5 * (i + 1))
    raise SystemExit("fetch failed: " + url)
if not os.path.exists("data/failures.json"):
    d = get(B + "/failures?fields=CERT,NAME,FAILDATE&limit=10000")
    json.dump([x["data"] for x in d["data"]], open("data/failures.json", "w"))
F = "CERT,REPDTE,ASSET,EQ,LNLSNET,NTLNLS,ELNATR"
out = "data/financials.csv.gz"
if os.path.exists(out): raise SystemExit("exists: " + out)
rows = 0
with gzip.open(out + ".part", "wt", newline="") as fh:
    w = csv.writer(fh); w.writerow(F.split(","))
    for y in range(2001, 2027):
        for md in ("0331", "0630", "0930", "1231"):
            rd = f"{y}{md}"
            if rd > "20260630": break
            d = get(f"{B}/financials?filters=REPDTE:{rd}&fields={F}&limit=10000")
            n = d["meta"]["total"]
            if n > 10000: raise SystemExit(f"{rd} has {n} > 10000 rows")
            for x in d["data"]:
                x = x["data"]; w.writerow([x.get(k) for k in F.split(",")])
            rows += len(d["data"]); print(rd, len(d["data"]), flush=True)
os.rename(out + ".part", out); print("rows", rows)
