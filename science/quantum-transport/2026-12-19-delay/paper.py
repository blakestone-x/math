"""Compile the delay proofs with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "The delay cost of a thermoelectric switch"
subtitle: "A fixed-order phase theorem, a joint resource bound and a 42-pole design"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A passive reciprocal four-port can keep the leading switch coefficient within a part per million of ideal using 42 determinant poles. The explicit design cuts peak proper delay by more than 39.35 percent compared with every power-maximizing profile that meets the specification, at the same normalized spectral spread. We prove a phase obstruction, give two constructions under a delay cap and supply rational certificates for the finite example.

Each chapter defines its own notation. Delay refers to the largest eigenvalue of the Wigner--Smith matrix at fixed reference planes. Physical time scales inversely with spectral width. The loss concerns the limiting power coefficient close to Carnot efficiency.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-delay/"+p)+")"
for name in ("delay","free","joint","finite","peak"):
    if name!="delay":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
