"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Prescribing many equilibria with two reservoirs"
subtitle: "A zero count for shifted powers, positive quadrature and reciprocal scattering"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Inside a chosen interior range we prescribe an arbitrary finite number of probe equilibria and the stability type of each. With $m$ targets, $2m+4$ simple determinant poles suffice, excluding an optional direct path. Local adjustments can independently control all $6m$ state and output coordinates. The supporting extended Chebyshev theorem allows arbitrary positive powers and multiplicities. A six-node certificate illustrates how narrow these designs can be.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-interpolation/"+p)+")"
for name in ["linear","cauchy","power","endpoint","compact","cost","phases","log-poles","offset","six_nodes"]:
    if name!="linear":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
