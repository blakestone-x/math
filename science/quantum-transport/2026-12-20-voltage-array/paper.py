"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When one energy band gives way to infinitely many"
subtitle: "Voltage at peak power in two-terminal thermoelectrics"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Choose a single elastic spectrum and allow both potentials to maximize power globally in either polarity. What is the greatest possible power if at least one maximum must have a prescribed minimum voltage? Above the cold-to-hot temperature ratio $0.860005510\\ldots$ we identify the transition from one interval to an infinite sequence of bands. Just above that temperature threshold we give the entire frontier for all band budgets and the price of edge precision. The temperature neighborhood in this last result is existential. All results are for fixed spectra, with no heat constraint.

The notation starts in the [temperature threshold paper](https://github.com/blakestone-x/math/tree/main/science/quantum-transport/2026-12-20-optimal-bias). The opening chapters treat loss of the single interval. The next chapters solve the limiting voltage problem via measures. The final chapters give supporting inequalities for exact power, a uniform finite-band classification and limits on precision. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-voltage-array/"+p)+")"
for name in ["band-test","transition","critical","endpoints","opening","third","cascade","infinite","chain","hierarchy","mixed","array","uniform","alln","finite-power","resolution"]:
    if name!="band-test":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--toc","--toc-depth=1","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
