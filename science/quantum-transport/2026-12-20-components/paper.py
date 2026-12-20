"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Which connections matter for power?"
subtitle: "Attraction, small groups of reservoirs and exponentially many outputs at the same heat"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two unit-channel leads at temperatures 2 and 1 can approach a matched-heat reciprocal power ceiling of $0.43162296413\\ldots$. With $N$ one-channel probes, isolated pairs give a sharp loss of order $N^{-1/2}$ and global convergence is possible. Triangles attain order $N^{-2}$ when one vertex can meet both leads. The same order can coexist with exponentially many attracting powers at exactly the reference heat, even if all poles of a rational scatterer have the same location. This last result has no uniform bound on pole multiplicity or measurement precision.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-components/"+p)+")"
for name in ["stable","active","four","triangles","attract","grid","exact_grid","box","potential","rigid","rapid"]:
    if name!="stable":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
