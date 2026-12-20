"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A constant voltage can sustain a current oscillation"
subtitle: "A sharp two-probe threshold and two reciprocal realizations"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** One floating Fermi reservoir cannot sustain a periodic oscillation with fixed leads and fixed elastic scattering. Two suffice, even along a reciprocal path. The first construction locates a supercritical Hopf bifurcation. An independent interval certificate encloses a full attracting cycle at specified voltage. The second construction uses four simple determinant poles. Simultaneous lead readings then identify the phase of the oscillation. Both basic devices consume electrical power.

The model assumes instantaneous Fermi equilibration, unit flat densities of states, and no propagation delays. Equation numbers and time scales are local to each construction.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-oscillation/"+p)+")"
for name in ["hopf","annulus","two","readout","harmonic"]:
    if name!="hopf":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
