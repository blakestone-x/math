"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A larger region of strict optimality"
subtitle: "Moving contact gaps in a four-terminal heat engine"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The stationary reciprocal engine at the direct maximum-power heat remains strictly optimal in a five-dimensional box of radius $0.010$. A quadratic loss estimate works even when two neighboring energy thresholds exchange order. The first proof establishes radius $0.006$ by pricing each displacement separately. The second rescales the power objective and integrates across a displaced gap to obtain the larger radius. This is a local result.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-basin/"+p)+")"
for name in ["proof","larger"]:
    if name!="proof":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|log|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
