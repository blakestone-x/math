"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When does infinite bias maximize thermoelectric power?"
subtitle: "An exact reciprocal limit, its directional counterpart and a change of optimal voltage"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At sufficiently small heat $q$, the power supremum of the unrestricted reciprocal engine solves a scalar equation involving the Jeffreys divergence at each lead. The voltage must escape to infinity. The supremum grows linearly in the allowed relative Carnot deficit, with exactly half the coefficient available under directional scattering. At every fixed temperature ratio the small-heat formula gives way to a finite-voltage improvement. With temperatures 2 and 1, the first onset lies between 0.75 and 1.066.

All chapters assume one mode per lead and allow arbitrarily many finite, individually equilibrated probes. The limit permits unbounded internal resources and unrestricted scattering complexity. The accompanying numerical examples are dimensionless.

The chapters cover the small-heat theorem, the scalar optimizer, high-voltage corrections, existence of the change, a sufficient heat interval and a finite-bias witness. Equation numbers restart in each.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-jeffreys/"+p)+")"
for name in ["frontier","contact","voltage","change","bypass","transition"]:
    if name!="frontier":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
