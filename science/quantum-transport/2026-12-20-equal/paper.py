"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A heat engine and an electrical load at the same heat input"
subtitle: "Power reversal at fixed lead settings and a sharp two-resonance threshold"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A passive reciprocal four-port with two floating Fermi probes can settle into two states of opposite electrical power at precisely the same hot heat input. The first two chapters enforce equality by a joint root and the third checks how the heat difference changes with voltage. Two broader resonances already give bistability under external drive. A one-resonance theorem supplies a matching obstruction under a restriction on the background. With many probes, the two shared resonances produce exponentially many stable currents. We also bound the minimum separation of the stable readings. Each article uses its own notation and terminal order.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-equal/"+p)+")"
for name in ["equal","equal6","crossing","binary","minimum","multiplicity","digits"]:
    if name!="equal":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
