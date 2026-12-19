"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How many internal links does a rational engine need?"
subtitle: "Sharp power loss under simultaneous limits on probes, modes, links and neighbors"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** At the direct maximum-power heat, a sequence of one-mode networks can approach the unrestricted reciprocal ceiling with loss of order $N^{-2}$. With rational scattering this requires at least order $N\\log N$ internal links and at least order $\\sqrt N$ neighbors per probe in the worst case. The two minimum orders cannot be attained simultaneously. We give sharp tradeoffs including arbitrary probe mode counts. The final chapters show that even one internal cycle of length three or four somewhere in the graph is necessary to approach the ceiling with one-mode probes. The arguments concern the exact support of the scattering matrix. Physical wiring and pole count are separate resources.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-sparse/"+p)+")"
for name in ["selector","packing","tree","joint","modes","all","girth","girth5"]:
    if name!="selector":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
