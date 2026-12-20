"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When an oscillating heat engine beats its steady branch"
subtitle: "Fixed voltage, equal mean heat and two floating Fermi probes"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The first two chapters certify supercritical Hopf bifurcations in four positive-output engines. Each has six disjoint reciprocal swap intervals and two floating probes. The third compares stable oscillating and steady operation in the same seven-interval circuit using different settings of a common energy shift. Both use the same voltage, external temperatures, channel counts and heat input. The gain is local and vanishes at the crossing. A specially tuned band changes its order from linear to square root in the heat decrement.

This analysis assumes an instantaneous inventory law, exact gate tuning and negligible control costs. Each run has fixed parameters. The comparator is the same circuit's nearby attracting steady branch. No improvement over optimized steady filters is asserted.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-engine-cycle/"+p)+")"
for name in ["engine","warm","comparison"]:
    if name!="engine":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
