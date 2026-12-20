"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Current oscillation powered by a temperature difference"
subtitle: "Two probes, four resonances and no direct lead transmission"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Any unequal lead temperatures suffice at fixed voltage, including zero. The first two chapters construct an autonomous oscillator and remove all direct transmission between the leads. The third evaluates the return, period and limiting response. The fourth gives a different mechanism with the probes confined near prescribed states, working for any distinct pair of leads. The final chapter proves that every fixed connected device has a neighborhood of equilibrium with global convergence.

These are existence and stability results for an instantaneous, constant-density inventory law. There is no uniform positive lower bound on frequency or output. The two constructions use different scales. Symbols and equation numbers are local to their respective chapters.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-thermal-cycle/"+p)+")"
for name in ["thermal","dark","returns","fixed-two","quiet"]:
    if name!="thermal":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
