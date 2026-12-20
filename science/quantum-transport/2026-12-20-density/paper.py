"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "The cost of changing reservoirs near Carnot"
subtitle: "Sharp orders for programmed scattering and a threshold for the storage density ratio"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Under ideal programmed contacts, any channel budget reaches the power multiplier given by a maximum cut. How quickly it does so depends on how probes can return both inventories. We determine the first loss in order. Two probes always have exponent $6/13$. For three probes with one channel each the square-root regime requires a density ratio of order at least $\\delta^{-3/2}$. Spare lead capacity can create three more intermediate regimes. The model does not charge for changing the filters.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-density/"+p)+")"
for name in ["density-map","single_gap","forced-three","forced-two","comparable","density","density-design","wide-lower","wide-column","wide-stability"]:
    if name!="density-map":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
