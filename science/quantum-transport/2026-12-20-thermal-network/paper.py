"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Can a bounded thermal response be causal?"
subtitle: "Selection and voltage pulses on grounded networks"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For the continuum coherent-source equations with constant unitary scattering, a response with bounded potentials and temperatures confined to a positive compact interval exists exactly for drives with uniformly bounded local mean square on active leads. Selection of such a response uses future data. Starting from equilibrium before a pulse instead gives exponential cooling on all affected probes. These results test the model assumptions and make no prediction of signals traveling backwards in time.

The equations and conventions follow the [one-probe theorem](https://github.com/blakestone-x/math/tree/main/science/quantum-transport/2026-12-20-anticipation). The first three chapters address general networks. The final two include an independent pointwise dissipation estimate, sign patterns on rings and a quantitative reciprocal example. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-thermal-network/"+p)+")"
for name in ["network","network-branch","network-rms","ring-pulse","ring-test"]:
    if name!="network":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
