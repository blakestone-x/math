"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A voltage pulse and a thermometer that responds too early"
subtitle: "Nonlinear feedback, the cost of confinement and a finite-time test"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A coherent time-dependent reservoir can pass periodic entropy tests. Coupled as a floating probe with constant scattering, a unique whole-line solution stays in a bounded temperature range away from zero. For any nonzero voltage pulse from equilibrium this solution is already warm before the drive. The solution with an unperturbed past instead cools toward zero. We give an exact trichotomy for initial data and bounds that separate the two responses at finite times. This diagnoses a continuum feedback rule.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-anticipation/"+p)+")"
for name in ["nonlinear","pulse","test"]:
    if name!="nonlinear":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
