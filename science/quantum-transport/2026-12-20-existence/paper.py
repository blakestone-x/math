"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When does a floating Fermi probe keep heating?"
subtitle: "A sharp threshold at three determinant poles"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two poles guarantee a steady state in every connected network of finitely many probes. Three suffice to force a single probe to heat indefinitely. At a critical resonance width its temperature grows as the cube root of time. The threshold is enclosed independently by residues and by real-axis integration.

The static criterion for population inversion is due to Shastry and Stafford, Theorem 3. The first chapter studies existence for coupled probes and the minimum order needed for a failure. The next two develop dynamics and quantitative examples for one probe. The final chapter gives a second test of the critical width. Equation numbering is local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-existence/"+p)+")"
for name in ["index","inversion","drift","panels"]:
    if name!="index":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
