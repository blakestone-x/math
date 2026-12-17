#!/usr/bin/env python3
"""Score every model with the checker and write LEADERBOARD.md.  Run from nuclear-masses/."""
import glob
import json
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor


def run(path):
    try:
        p = subprocess.run([sys.executable, "checker/check.py", path], capture_output=True,
                           text=True, timeout=700)
        return json.loads(p.stdout.strip().splitlines()[-1])
    except Exception as e:
        return {"model": path, "error": "%s: %s" % (type(e).__name__, e)}


paths = sorted(glob.glob("models/*.py") + glob.glob("fleet/*/model*.py"))
with ThreadPoolExecutor(3) as ex:
    res = list(ex.map(run, paths))
ok = sorted((r for r in res if "error" not in r), key=lambda r: r["total_bits"])
bad = [r for r in res if "error" in r]
out = ["# Leaderboard: nuclear masses (rules v%s)" % (ok[0]["rules"] if ok else "?"), "",
       "Total bits = program bits + data bits, for 2,549 measured masses. Lower is better.",
       "", "| # | Model | Total bits | Program | Data | Bits per nuclide | Median error (keV) |",
       "|---|---|---|---|---|---|---|"]
for i, r in enumerate(ok, 1):
    out.append("| %d | `%s` | %s | %s | %s | %.2f | %s |" % (
        i, r["model"], format(round(r["total_bits"]), ","), format(r["program_bits"], ","),
        format(round(r["data_bits"]), ","), r["data_bits_per_nuclide"],
        format(r["median_abs_keV"], ",")))
if bad:
    out += ["", "Rejected or failed:", ""] + ["- `%s`: %s" % (r["model"], r["error"]) for r in bad]
open("LEADERBOARD.md", "w").write("\n".join(out) + "\n")
json.dump(res, open("tools/last_scores.json", "w"), indent=1)
print("\n".join(out))
