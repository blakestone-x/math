"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "The price of reusing resonances"
subtitle: "A sharp degree tradeoff at the directional maximum"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For a rational switch, differentiating its probability makes a pole of order $m$ count $m+1$ times. We show this extra unit is sharp for the twelve switches of the two-probe directional optimum. In a broad range of location budgets each additional distinct pole saves one unit of determinant degree to leading order. A rational step constructed from a weighted integral attains the bound and the optimal order of peak delay together. The final chapter separates a numerical benchmark with simple poles from an exact example with repeated poles.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-repeated-poles/"+p)+")"
for name in ["semicircle","splice","demo"]:
    if name!="semicircle":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
