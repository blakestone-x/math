"""Compile the forest chapters using Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
root=Path(__file__).resolve().parent
parts=[r"""---
title: "Power limits of acyclic probe networks"
subtitle: "Path length, temperature, mode count and six-probe components"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** Consider a reciprocal heat engine with one mode per lead, temperatures 2 and 1 and the heat input of the best direct engine, or its positive cap. Each Fermi probe separately conserves particle and energy currents. No cycle of probe-to-probe connections is allowed. An open path of $N$ one-mode probes achieves the best possible order $N^{-1}$ for the absolute power shortfall from the unrestricted ceiling. With maximum path length $D$ and probe temperature ceiling $T\ge2$, the sharp order is $[N\min(D,T)]^{-1/2}$. With multiple modes, moving from two internal steps to three permits a change from inverse-square to inverse-fourth-power loss in probe count. We prove a joint law for all four resources and certify finite six-probe components.

The first two chapters treat single-mode paths. The third gives the obstruction for stars and a construction with two adjacent centers. The fourth combines these arguments for arbitrary mode budgets. The final chapter gives finite examples and the scope of their numerical verification.
"""]
base='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/'
def link(m):
    path=m[1]
    return ']('+base+(path[3:] if path.startswith('../') else '2026-12-19-forests/'+path)+')'
for i,name in enumerate(['path','diameter-upper','stars','forest-modes','finite'],1):
    if i>1:parts.append(r'\newpage')
    body=(root/(name+'.md')).read_text()
    body=body.replace('# ',f'# Chapter {i}. ',1)
    parts.append(re.sub(r'\]\(([\w./-]+\.(?:md|py|txt|json))\)',link,body))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(root/'paper.pdf')],input='\n\n'.join(parts),text=True,check=True)
