"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "What does a free switching schedule buy?"
subtitle: "A sharp leading capacity and limits on the first correction"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For two leads and any finite list of floating reservoirs, prescribed time variation of energy-preserving reciprocal scattering attains the maximum cut to leading order near Carnot. With unit channels this changes one probe from one to two direct engines and two probes from three to four. It assumes zero cost and zero frequency conversion. An inventory gradient gives a square-root obstruction with at least two probes. A three-probe assignment with a small auxiliary reservoir matches that order. We also give a numerical coefficient in the strict loss bound for all efficiencies.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-programmed/"+p)+")"
for name in ["rate","root_gap","programmed","three-moving","relay","relay-stability","relay-modes"]:
    if name!="rate":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
