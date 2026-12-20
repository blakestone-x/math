"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Can oscillation raise the power of a heat engine?"
subtitle: "An attracting cycle and every steady gate setting at matched heat"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** In an instantaneous model of two floating Fermi reservoirs, a passive engine produces over 20.901% more power in an attracting cycle than at any attracting steady gate setting at the same mean heat. The absolute power is small. An unstable equilibrium and a stable lower-heat equilibrium each reverse the comparison.

The first chapter specifies the seven reciprocal bands and joins the bounds. The second encloses the periodic orbit and its period with a validated moving frame. The third rules out missing equilibria and describes the change of order at a critical direct bandwidth. The fourth verifies a counterexample to relaxing the heat equality. All lead and gate settings are static. The conclusions are specific to these spectra and inventory dynamics.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-gate/"+p)+")"
for name in ["comparison","cycle","global","cap_counter"]:
    if name!="comparison":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
