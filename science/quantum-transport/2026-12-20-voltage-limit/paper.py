"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How far can voltage at peak power exceed the single-line value?"
subtitle: "Six significant digits uniformly over temperatures and fixed spectra"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** When both chemical potentials maximize power, the largest possible excess in voltage divided by temperature difference over the single-line reference rounds to $3.67091\\times10^{-8}$. Three full intervals suffice for the same rounded supremum. The comparison is an absolute difference in normalized voltage, with no heat constraint. The result gives little reason to build a more elaborate device solely to raise that voltage.

The first two chapters give a two-line example and an upper certificate using one translated competitor. The next two sharpen both bounds. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-voltage-limit/"+p)+")"
for name in ["pair","ceiling","triple","tight"]:
    if name!="pair":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
