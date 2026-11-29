"""Frozen with PREREG_threshold_2026-11-29.md. Usage: python -I threshold_tests.py DATA_DIR {dev|confirm} OUT.json"""
import sys, re, json, math, zipfile, hashlib, statistics
import xml.etree.ElementTree as ET
from scipy.stats import binomtest, wilcoxon, mannwhitneyu

D, half, out = sys.argv[1], sys.argv[2], sys.argv[3]
assert half in ("dev", "confirm")
M = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"
R = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}"


def sheets(path):
    """Return {sheet name: list of rows}, each row a list of cell strings placed by column letter."""
    z = zipfile.ZipFile(path)
    ss = []
    if "xl/sharedStrings.xml" in z.namelist():
        ss = ["".join(t.text or "" for t in si.iter(M + "t"))
              for si in ET.fromstring(z.read("xl/sharedStrings.xml")).findall(M + "si")]
    rels = {r.get("Id"): r.get("Target") for r in ET.fromstring(z.read("xl/_rels/workbook.xml.rels"))}
    res = {}
    for s in ET.fromstring(z.read("xl/workbook.xml")).find(M + "sheets"):
        tgt = rels[s.get(R + "id")].lstrip("/")
        tgt = tgt if tgt.startswith("xl/") else "xl/" + tgt
        rows = []
        for row in ET.fromstring(z.read(tgt)).iter(M + "row"):
            cells = {}
            for c in row.findall(M + "c"):
                v = c.find(M + "v")
                x = v.text if v is not None and v.text is not None else ""
                if c.get("t") == "s" and x:
                    x = ss[int(x)]
                elif c.get("t") == "inlineStr":
                    x = "".join(t.text or "" for t in c.iter(M + "t"))
                n = 0
                for ch in re.match(r"[A-Z]+", c.get("r")).group(0):
                    n = n * 26 + ord(ch) - 64
                cells[n - 1] = x
            w = max(cells) + 1 if cells else 0
            rows.append([cells.get(i, "") for i in range(w)])
        res[s.get("name")] = rows
    return res


def table(rows):
    h = rows[0]
    return h, [dict(zip(h, r + [""] * (len(h) - len(r)))) for r in rows[1:] if any(r)]


def fnum(x):
    try:
        v = float(x)
    except (ValueError, TypeError):
        return None
    return v if math.isfinite(v) else None


def truthy(x):
    return str(x).strip().lower() in ("1", "true", "1.0")


def in_half(key):
    return (hashlib.sha256(key.encode()).digest()[0] % 2 == 0) == (half == "dev")


def sign(xs):
    pos = sum(1 for x in xs if x > 0); nz = sum(1 for x in xs if x != 0)
    p = binomtest(pos, nz, 0.5, alternative="greater").pvalue if nz else None
    return pos, nz, p


S6 = sheets(f"{D}/NIHMS1642568-supplement-6.xlsx")
S4 = sheets(f"{D}/NIHMS1642568-supplement-4.xlsx")
result = {"half": half, "label": "real system, mapped capacities"}

# ---------- K0 / K1: shape of binned curves ----------
for org, key in (("eco", "eck_tag"), ("bsu", "locus_tag")):
    _, ann = table(S6[f"ontological annotations ({org})"])
    name = {a[key]: a["gene"] for a in ann if a.get(key)}
    h, binned = table(S6[f"binned fitness medians ({org})"])
    xs = [c for c in h[1:] if fnum(c) is not None]
    assert len(xs) == 17, xs
    genes = []
    for r in binned:
        tag = r["locus_tag"]; g = name.get(tag)
        if g is None or not in_half(g):
            continue
        pts = [(float(c), fnum(r[c])) for c in xs if fnum(r[c]) is not None]
        if len(pts) < 9 or pts[0][0] > 0.20 + 1e-9 or pts[-1][0] < 0.80 - 1e-9:
            continue
        (x0, flo), (x1, fhi) = pts[0], pts[-1]
        Dd = flo - fhi
        ci = None
        if Dd != 0:
            ci = statistics.mean((f - (flo + (fhi - flo) * (x - x0) / (x1 - x0))) / Dd for x, f in pts)
        genes.append({"gene": g, "tag": tag, "n_bins": len(pts), "D": Dd, "CI": ci})
    k0 = sign([g["D"] for g in genes])
    inf = [g["CI"] for g in genes if g["D"] >= 0.2 and g["CI"] is not None]
    k1 = sign(inf)
    k0_pass = k0[2] is not None and k0[2] < 0.05
    res = {
        "usable_genes": len(genes),
        "K0": {"pos": k0[0], "nonzero": k0[1], "p": k0[2], "median_D": statistics.median([g["D"] for g in genes]) if genes else None,
               "verdict": "pass" if k0_pass else "fail"},
        "K1": {"n": len(inf), "pos": k1[0], "nonzero": k1[1], "p": k1[2],
               "median_CI": statistics.median(inf) if inf else None,
               "share_CI_gt_0.1": sum(c > 0.1 for c in inf) / len(inf) if inf else None,
               "share_absCI_le_0.1": sum(abs(c) <= 0.1 for c in inf) / len(inf) if inf else None,
               "share_CI_lt_-0.1": sum(c < -0.1 for c in inf) / len(inf) if inf else None,
               "wilcoxon_p": wilcoxon(inf, alternative="greater").pvalue if len(inf) >= 10 else None},
        "genes": genes,
    }
    if not k0_pass:
        res["K1"]["verdict"] = "invalid"
    else:
        res["K1"]["verdict"] = "pass" if (k1[2] is not None and k1[2] < 0.05) else "fail"
    result[org] = res

# ---------- K2: early vs late window, E. coli ----------
_, early = table(S4["relative fitness (eco data)"])
_, late = table(S4["10-15 relfit (eco)"])
late_by = {(r["variant"], r["original"]): r for r in late}
dt = []
for r in early:
    if not truthy(r.get("family_retained", "")) or not in_half(r["gene"]):
        continue
    l = late_by.get((r["variant"], r["original"]))
    if l is None:
        continue
    e, la = fnum(r["relative fitness (mean)"]), fnum(l["relative fitness (mean)"])
    if e is None or la is None or min(e, la) >= 0.9:
        continue
    dt.append(la - e)
_, ce = table(S4["relative fitness (eco controls)"])
_, cl = table(S4["10-15 relfit (eco controls)"])
cl_by = {r["variant"]: r for r in cl}
dc = []
for r in ce:
    if not in_half(r["variant"]):
        continue
    l = cl_by.get(r["variant"])
    if l is None:
        continue
    e, la = fnum(r["relative fitness (mean)"]), fnum(l["relative fitness (mean)"])
    if e is None or la is None:
        continue
    dc.append(la - e)
k2 = {"n_affected": len(dt), "n_controls": len(dc),
      "median_d_affected": statistics.median(dt) if dt else None,
      "median_d_controls": statistics.median(dc) if dc else None}
if len(dt) < 100 or len(dc) < 100:
    k2["verdict"] = "underpowered"
else:
    mw = mannwhitneyu(dt, dc, alternative="less")
    k2["p"] = mw.pvalue
    k2["rank_biserial"] = 1 - 2 * mw.statistic / (len(dt) * len(dc))  # > 0 means affected d lower
    k2["verdict"] = "pass" if mw.pvalue < 0.05 else "fail"
result["K2"] = k2

with open(out, "w") as f:
    json.dump(result, f, indent=1)
for org in ("eco", "bsu"):
    print(org, "usable", result[org]["usable_genes"], "K0", {k: result[org]["K0"][k] for k in ("pos", "nonzero", "p", "verdict")},
          "K1", {k: result[org]["K1"][k] for k in ("n", "pos", "p", "median_CI", "verdict")})
print("K2", k2)
