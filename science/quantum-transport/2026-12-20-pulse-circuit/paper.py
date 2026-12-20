"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "From a thermoelectric pulse to a four-port test"
subtitle: "Two passive circuits, tolerances, finite memory and an entropy warning"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two 26-pole reciprocal designs in an electrically powered Fermi model give a current ratio above 1,109. A separate 52-pole real-signal analog enables a two-frequency rejection test at 5 GHz. In a finite-coherence packet model the pulse survives at long storage times, but the measured entropy production can have the wrong sign.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-pulse-circuit/"+p)+")"
for name in ["tube","rational","rf","synthesis","modules","packets","packet_entropy"]:
    if name!="tube":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
