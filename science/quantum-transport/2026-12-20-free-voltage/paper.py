"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "An autonomous engine beyond steady mixtures"
subtitle: "Two free lead potentials, both polarities and a sharp numerical bracket"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The mean output of an attracting oscillation can exceed the power of every mixture of equilibria at the same or lower heat, even when both lead potentials vary independently in the comparison. Two matching estimates put the power advantage strictly between $5.70$ and $5.735$ times $10^{-13}$. This is a mathematical separation in the instantaneous Fermi model. A finite passive rational version follows by continuity and exclusion of escaping maximizers.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-free-voltage/"+p)+")"
for name in ["joint"]:
    if name!="joint":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
