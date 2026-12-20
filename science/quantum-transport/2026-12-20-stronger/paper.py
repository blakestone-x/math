"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "A cycle above every steady power"
subtitle: "A quantitative separation and an obstruction for all direct filters"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** In a four-terminal reciprocal engine at fixed lead temperatures 2 and 1, the steady power shortfall lies between 0.214850 and 0.214864 percent of cycle power. This includes arbitrary steady potentials and heat. Replacing the direct filters alone can never reach 0.2181 percent at this orbit. The proof uses a mathematical inventory model with low output and long periods.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-stronger/"+p)+")"
for name in ["strong","cycle","converse"]:
    if name!="strong":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
