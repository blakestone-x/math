"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "The first gain from directional transport"
subtitle: "Two floating probes near Carnot efficiency"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A pair of short directed cycles raises power by a sharp positive multiple of heat to the $15/8$ power. We derive the coefficient, the optimal division of a limited directional budget, and the unique maximizing states and probabilities for sufficiently small positive heat. The fourth chapter separates two competing return geometries by a fourth-order calculation. Each chapter defines its own scales. In particular the last two use a fourth root of the natural width as their parameter $t$.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-cycle-gain/"+p)+")"
for name in ["small","third","cycle-cost","branch","reciprocal"]:
    if name!="small":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
