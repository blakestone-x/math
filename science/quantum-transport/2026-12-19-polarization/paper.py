"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How many distinct resonances does a sharp filter need?"
subtitle: "Weighted polarization on the circle and a thermoelectric design law"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For a periodic logarithmic kernel the unique way to maximize the minimum potential with a fixed total weight on a fixed number of sites is to use uniform spacing and equal weights. Conformal mapping and a Dirichlet integral prove the inequality. Coupling it to the derivative bound for rational switches determines a sharp coefficient and a necessary density of resonances. The last sections treat a sparser regime and provide independent rational enclosures of three values of the limiting curve. Each chapter uses local notation.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-polarization/"+p)+")"
for name in ["transition","lattice","periodic","endpoints","sparse","arithmetic"]:
    if name!="transition":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
