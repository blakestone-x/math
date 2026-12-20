"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Voltage at maximum power"
subtitle: "A temperature threshold and a sharp frontier for fixed thermoelectric filters"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** After a single-channel filter has been chosen, optimize both potentials for power. For cold-to-hot temperature ratios up to $0.860005510\\ldots$ the voltage at maximum power is bounded by the value for a single narrow line. We give the optimal design at every admissible voltage target, with eight enclosed examples. Above the threshold, a second energy band can raise the voltage. The excess from a local maximum and from a global maximum have different leading powers as the threshold is approached.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-optimal-bias/"+p)+")"
for name in ["voltage","frontier","designs","stationary","onset","cost"]:
    if name!="voltage":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
