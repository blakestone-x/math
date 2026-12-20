"""Compile the six chapters with original local equation numbers."""
from pathlib import Path
import re
import subprocess

here=Path(__file__).resolve().parent
parts=[r"""---
title: "Sharp costs for a weighted step"
subtitle: "Rational two-port filters with any number of resonance locations"
date: "20 December 2026"
fontsize: 11pt
geometry: margin=0.78in
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted draft for independent review.** The first three chapters derive a uniform equivalent for one compactly observed jump, including leading constants when the number of locations stays fixed. The remaining chapters develop the local synthesis, large-budget construction and sparse integer allocation for several jumps. Each chapter uses local notation and equation numbers. The loss is a weighted integral of probability error. All designs assume ideal passive rational inner scattering.
"""]
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    name=m[1]
    return "]("+base+(name[3:] if name.startswith("../") else here.name+"/"+name)+")"
for name in ("fixed","bessel","unique","weighted","regimes","allocation"):
    doc=(here/(name+".md")).read_text()
    front,body=doc.split("\n---\n",1)
    title=re.search('title: "(.*)"',front)[1]
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|txt))\)",link,body)
    if name!="fixed":
        parts.append(r"\newpage")
    parts.append("# "+title+"\n\n"+body.lstrip())
subprocess.run(["pandoc","-f","markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
