"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Two stable states of a passive thermoelectric device"
subtitle: "Coupled temperature and voltage probes beyond linear response"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A fixed four-port can produce or consume electrical power at the same lead settings, depending on which stable state its two floating probes occupy. We give disjoint reciprocal energy bands and separate rational inner examples of determinant degrees six and seven. The interval proofs certify distinct local equilibria and their linear stability. Power and heat are reported separately for each state. The articles use local notation.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-bistability/"+p)+")"
for name in ["scope","roots","rational","split6"]:
    if name!="scope":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
