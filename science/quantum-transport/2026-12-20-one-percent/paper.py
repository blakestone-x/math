"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Beyond one percent at every steady voltage"
subtitle: "A passive heat engine and a limit on direct redesigns"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For a fixed two-probe circuit the unrestricted steady power shortfall is 1.052043 to 1.052106 percent of the cycle output. Even at exact heat the upper endpoint is below 1.052647 percent. These large relative changes come at very small absolute output. A uniform inequality limits the effect of changing only the two direct paths.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-one-percent/"+p)+")"
for name in ["wide","cycle","converse"]:
    if name!="wide":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
