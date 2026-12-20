"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "An autonomous cycle above the entire steady power range"
subtitle: "A reciprocal engine with eight bands and two floating reservoirs"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Even with arbitrary steady heat input and both lead potentials free, the steady supremum of one fixed device can be lower than the power on an attracting periodic orbit. A second certificate gives a near match using one equilibrium at exactly the orbit's mean heat. The difference is between 1.468 and 1.471 parts per billion of cycle power. The comparison is mathematical. The density of states is flat, the inventories equilibrate internally without delay, and a period exceeds 2.8 billion model time units.

The first chapter gives the circuit, global upper bound and near match. The second proves existence and attraction for the orbit on the six bands involving probes. The two direct bands leave that motion unchanged.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-cycle-power/"+p)+")"
for name in ["power","cycle"]:
    if name!="power":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
