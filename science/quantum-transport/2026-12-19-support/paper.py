"""Compile the support and witness calculations with Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
root=Path(__file__).resolve().parent
parts=[r"""---
title: "Global power bounds for reciprocal heat engines"
subtitle: "Time sharing, matched heat and unrestricted power"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** At temperatures 2 and 1, we give linear support inequalities for all finite reciprocal engines with one mode per lead and individually balanced Fermi probes. Feasible operating points come within $4\cdot10^{-8}$ of the corresponding upper bounds on maximum power, both at matched heat and without a heat limit. With ideal time sharing at average heat 1.066, two operating points reach a power within $7.1\cdot10^{-9}$ of a global upper bound. The first chapter develops a voltage interpolation method and applies it to time sharing. The second adjusts the method for two other supporting lines. The results rely on earlier proofs of contact completion, analytic quadrature and direct-excess interpolation linked throughout.
"""]
base='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/'
def link(m):
    path=m[1]
    return ']('+base+(path[3:] if path.startswith('../') else '2026-12-19-support/'+path)+')'
for name in ['mixed','high']:
    if name=='high':parts.append(r'\newpage')
    body=(root/(name+'.md')).read_text()
    parts.append(re.sub(r'\]\(([\w./-]+\.(?:md|py|txt))\)',link,body))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(root/'paper.pdf')],input='\n\n'.join(parts),text=True,check=True)
