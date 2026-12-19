"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Counting repeated resonances at matched heat"
subtitle: "A ten-step pattern and a bound uniform in the number of locations"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** We study the strict local maximum of a reciprocal engine with two floating reservoirs. At one allowed pole location the determinant degree must grow as the inverse of the shortfall. With three locations the square root of that degree suffices. For every location budget we give matching bounds up to constant factors, including the logarithmic powers and a simultaneous bound on peak delay. The results describe ideal passive filters with no minimum spacing or tolerance constraints.
''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-locations/"+p)+")"
for name in ["locations","allocation","uniform"]:
    if name!="locations":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
