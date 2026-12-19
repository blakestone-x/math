"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "The maximum power of a directional two-probe engine"
subtitle: "Global exclusion and uniqueness at the heat of the best direct engine"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At lead temperatures 2 and 1 with one mode per terminal, allowing directional transport raises the global power maximum from $0.37038077406153\\ldots$ to $0.37428424456118\\ldots$. The optimum is an energy-dependent permutation with twelve changes. The proof covers arbitrary positive probe temperatures, unbounded potentials, arbitrary measurable directional routing and both matched heat conventions. The four technical chapters give the large-bias estimate, the compact charge bounds, the price interpolation near the optimum and the local strict penalty. Each uses its own energy coordinate as stated.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-directional-maximum/"+p)+")"
for name in ["global","large","fees","middle","radius","heat"]:
    if name!="global":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
