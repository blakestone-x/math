"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How costly are nearly equal probe temperatures?"
subtitle: "Sharp mode orders at fixed heat and at a heat cap"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At temperatures 2 and 1, choose a power strictly between the best direct value and the reciprocal supremum with an unrestricted number of probes. The target heat is the input at the direct maximum. With two allowed inverse temperatures of separation $\\delta$ centered between the lead inverse temperatures, the least probe mode count grows as $\\delta^{-6}$. Adding their midpoint changes this to $\\delta^{-4}$. The proofs allow unbounded bias and unconstrained probe potentials. A construction with rational reciprocal scattering gives the upper bounds. It leaves scattering complexity and precision unrestricted.

The first two chapters develop the construction and bounded-bias estimates. The third treats every bias and the full range of target powers for each heat condition. The fourth bounds how many modes must lie near particular temperatures. Equation numbers restart in each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-temperatures/"+p)+")"
for name in ["spread","alphabet","unrestricted-bias","composition"]:
    if name!="spread":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
