"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A passive heat engine outside the steady convex hull"
subtitle: "Global separation under a heat cap with two floating probes"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At fixed lead temperatures and voltage the same reciprocal device can deliver a mean power in an attracting periodic orbit that exceeds the power of every mixture of equilibrium settings drawing no greater mean heat. The control is a common energy offset, held fixed during each run. A linear price on heat certifies the result even against unstable solutions. The comparison excludes transient work.

Two direct transmission windows are studied in separate devices. In the second, the rigorous gap exceeds 0.706 parts per million of cycle power. The final chapter proves persistence for sufficiently accurate symmetric rational scatterers and gives a general escape bound for the lead potentials. The reservoir dynamics assume instantaneous internal equilibration and fixed unit storage density.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-steady-mixtures/"+p)+")"
for name in ["cap","thin","rational"]:
    if name!="cap":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
