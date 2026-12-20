"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "No finite bound on stable thermoelectric readings"
subtitle: "Two floating probes, one channel per terminal"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For every fixed pair of distinct leads, there are passive reciprocal four-ports with arbitrarily many stable simultaneous voltage and temperature readings. The number of probes remains two. We give a construction by finite swaps, a three-edge path example for appropriate bias, and a rational realization with arbitrarily weak transmission. A fixed circuit gives all the indicated solutions for its prescribed finite target count. Each chapter uses local notation.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-multistability/"+p)+")"
for name in ["many","chain","poles"]:
    if name!="many":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
