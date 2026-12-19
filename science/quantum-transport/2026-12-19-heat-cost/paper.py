"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A sharp resonance cost at finite heat input"
subtitle: "Power, scattering delay and exact balance with two floating probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** We ask how closely a passive rational four-port can approach a strict local maximum of ideal thermoelectric power. We obtain matching asymptotic bounds on the number of determinant poles. Each of two changes that replace both contacts by a single direct path costs four times as much in the leading coefficient as adding or removing one swap. The same causal design achieves the inverse-linear order required of peak proper delay. An alternative factorization gives a circuit prescription. The results are local in bias and probe parameters. No physical test or global power optimum is claimed.

Chapters use local notation and equation numbers. The lower proof uses the earlier certified stationary root. The endpoint and speed argument, balance certificate, sharp synthesis and explicit product follow in that order.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-heat-cost/"+p)+")"
for name in ["cost","speed","balance","sharp-delay","product"]:
    if name!="cost":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
