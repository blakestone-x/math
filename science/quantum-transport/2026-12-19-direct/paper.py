"""Compile both proofs with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When does time sharing improve direct thermoelectric power?"
subtitle: "Optimal voltage, spectral variation and a strict gain at every temperature ratio"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The unrestricted one-mode heat frontier has a unique exposed optimum at each positive heat cap below the maximum-power heat. Limiting total variation of transmission to one changes this conclusion. A full step and a half-height window at different voltages give a straight segment in the frontier of time averages. Throughout its interior every static strategy loses. A second proof shows the ratio of endpoint heats exceeds 1.2. An exact worked example at temperatures 2 and 1 gives a gain between 0.733063 and 0.733064 percent before switching costs.

Each chapter defines its own notation. In the first, the fractional price is called $t$. In the second, $t$ denotes a normalized window length. The third calls that length $m$. The final example restores the original power and heat units.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-direct/"+p)+")"
for name in ("direct","variation","width","example"):
    if name!="direct":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
