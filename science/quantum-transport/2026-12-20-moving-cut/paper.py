"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A power bound at every efficiency for moving reservoirs"
subtitle: "A direct comparison for arbitrary numbers of channels and arbitrary temperature ratios"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A single direct mode defines the reference curve. Multiply it by the maximum weighted cut separating the leads to bound every sustained power, also under directional scattering. A compactly supported change of the temperature prices forces a uniform shortfall below that comparison at every fixed positive Carnot deficit if a probe is present. With at least three probes the multiplier is nevertheless sharp in the limit. The first two chapters develop intermediate bounds. Chapters three through five give the full result.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-moving-cut/"+p)+")"
for name in ["cut","all_efficiency","folded","strict","cubic_gap"]:
    if name!="cut":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
