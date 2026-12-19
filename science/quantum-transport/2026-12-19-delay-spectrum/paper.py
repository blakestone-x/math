"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Sum rules for the edge poles of a rational switch"
subtitle: "Delay products, displacement of the peaks and all inverse moments"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** On a power-maximizing switch the pole heights in edge units have a common limiting sequence. The proposed identities express every positive integer inverse moment as a polynomial in $1/\\pi^2$ with rational coefficients. They yield a finite-arithmetic way to locate individual heights. We also obtain finite-order identities and the leading corrections to each peak location. These results depend on the analytic power, geometry and delay arguments cited in the chapters.

We use the centered energy coordinate with standard deviation $1/\\sqrt3$ under the normalized transmission. The applications concern the leading power coefficient near Carnot efficiency, where the actual output vanishes. The checks are finite calculations and diagnostics. This is AI-assisted research for independent review.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-delay-spectrum/"+p)+")"
for name in ["products","peaks","spectral"]:
    if name!="products":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
