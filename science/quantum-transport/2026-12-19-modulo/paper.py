"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When one more resonance changes the leading cost"
subtitle: "Integer allocation at the directional power maximum"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The two-probe engine has twelve changes in its ideal assignment. The leading cost of approximating it can depend on the number of pole locations modulo twelve. One location can serve all six interval gates. We give matching asymptotics for every growing sublogarithmic count and matching orders for every fixed count. The last chapter pairs rank changes in arbitrary dimension.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-modulo/"+p)+")"
for name in ["unified","critical-upper","bounded","routing"]:
    if name!="unified":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
