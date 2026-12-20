"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Can motion improve the leading power of two probes?"
subtitle: "The sharp coefficient under common bounds and a strict obstruction without them"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For fixed scattering and invariant means, two floating probes retain the stationary leading coefficient near Carnot on common compact ranges. The result covers all mode counts, directions and ratios of storage densities. We also treat specified transmission tails. With reciprocal unit channels and no common state or spectral bounds the upper factor is strictly below four, and for shrinking probe spectra it is exactly three. Each chapter defines its own notation.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-invariant/"+p)+")"
for name in ["concentration","compact","weighted","moving-modes","strict","local"]:
    if name!="concentration":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
