"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Exact current ratios with a single prescribed resonance"
subtitle: "Reciprocity, directional sorting and the sharp cost of conversion"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Every vector of particle and energy currents in the finite Fermi model can be reproduced at any strictly reduced common scale, using one pole location chosen in advance. The order penalty depends on reciprocity. A separate result gives the largest universal fraction of directional currents that can be converted into reciprocal currents on the same modes. The proofs concern exact integrated moments. They impose no bandwidth, fabrication or sensitivity constraints.
''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-prescribed/"+p)+")"
for name in ["one","directional-prescribed","dilution"]:
    if name!="one":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
