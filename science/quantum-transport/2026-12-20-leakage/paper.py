"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When a weak contact arrests probe heating"
subtitle: "Temperature, relaxation time and the complete transient"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two passive contacts can have the same peak transmission and vastly different cooling effects. We derive the singular limit with both contacts present and give a uniform description of the scaled trajectory for all times. In the pure resonant case an additive estimate remains accurate even for exponentially large model temperatures. The examples test the approximations by independent integrations. They assume an unbounded electronic spectrum and constant density of states.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-leakage/"+p)+")"
for name in ["leak","realaxis","offsets"]:
    if name!="leak":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
