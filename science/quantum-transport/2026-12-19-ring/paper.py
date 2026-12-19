"""Compile the ring and forest arguments with Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
root=Path(__file__).resolve().parent
parts=[r"""---
title: "Approaching the reciprocal power limit with one ring"
subtitle: "Counting contacts, internal cycles and energy bands"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** Consider a reciprocal heat engine at temperatures 2 and 1 with one external mode per lead. Require the heat drawn by the best direct engine, or use its positive heat cap. With $N$ individually balanced one-mode Fermi probes, the optimal loss from the unrestricted power ceiling has order $N^{-2}$. We attain this rate using one internal cycle of full-swap intervals. Each probe in the asymptotic construction contacts only one lead. Removing all internal cycles forces at least order $1/N$ loss, even if each probe can contact both leads. An extension permits arbitrary mode counts. The number of one-mode probes meeting the leads also yields a sharp lower bound regardless of the resources available on auxiliary probes. Six finite ring examples allow both leads to visit each probe on disjoint intervals. With 480 probes the ideal power is within $0.000117$ of the unrestricted global upper bound. The examples have no prescribed temperature or bandwidth limit.
"""]
base='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/'
def link(m):
    path=m[1]
    return ']('+base+(path[3:] if path.startswith('../') else '2026-12-19-ring/'+path)+')'
for name in ['ring','forest']:
    if name=='forest':parts.append(r'\newpage')
    body=(root/(name+'.md')).read_text()
    parts.append(re.sub(r'\]\(([\w./-]+\.(?:md|py|txt|json))\)',link,body))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(root/'paper.pdf')],input='\n\n'.join(parts),text=True,check=True)
