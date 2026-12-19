"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A corner in the thermoelectric power frontier"
subtitle: "Where finite voltage first overtakes the infinite-voltage limit"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For hot and cold temperatures 2 and 1 with one mode per lead and unrestricted finite reciprocal probes, the first change of optimal voltage occurs at a heat strictly between 1.065979 and 1.065980. Every finite limiting voltage at onset lies between 3.106 and 3.114. The slope of maximal power increases by more than 0.020 there. At average heat 1.066, time sharing between two operating points can strictly outperform the full static supremum. This comparison permits changing the network and neglects switching losses.

The first chapter gives the exclusion bounds, the error estimates and a matching finite-voltage witness. The second proves the corner, the switching advantage and existence of the right derivative. The earlier small-heat paper supplies notation, auxiliary results and the analytic strip bound used in numerical integration.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-corner/"+p)+")"
for name in ["continuation","corner"]:
    if name!="continuation":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
