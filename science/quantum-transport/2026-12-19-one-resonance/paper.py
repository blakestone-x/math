"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "One resonance location suffices at low heat"
subtitle: "Two floating Fermi reservoirs with unrestricted internal channel counts"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At sufficiently small heat and any fixed temperature ratio, the reciprocal power supremum with two probes is governed by two affine Fermi return costs. Even unlimited channel counts on the two probes leave a strictly positive fourth-order power gap to arbitrary finite networks. The optimum can be approached with a single distinct simple pole repeated in parallel. At temperatures 2 and 1 a separate quantitative argument covers every heat input up through 0.75.

The first chapter gives the asymptotic argument, the second verifies the heat range and the third constructs eight finite examples with explicit rational blocks. The difference between the number of pole locations and the determinant degree is essential. A single resonance location need not mean a small realization. Equation numbers restart in each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-one-resonance/"+p)+")"
for name in ["affine","finite","poles"]:
    if name!="affine":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
