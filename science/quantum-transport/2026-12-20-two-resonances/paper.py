"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How many resonances make a passive oscillator?"
subtitle: "A sharp bound on isolated energies and a two-pole construction"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** With two floating Fermi reservoirs, a fixed reciprocal unitary can support an attracting periodic current at every distinct pair of lead states. In the point-contact model three energies are necessary and sufficient. In the rational model two simple determinant poles suffice if a constant background is allowed. Transmission away from their centers supplies an additional part of the dynamics. No lower bound on useful power or frequency follows. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-two-resonances/"+p)+")"
for name in ["three","two-poles"]:
    if name!="three":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
