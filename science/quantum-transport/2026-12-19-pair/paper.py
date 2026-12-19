"""Compile the pair arguments with Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
root=Path(__file__).resolve().parent
parts=[r"""---
title: "Choosing two probe temperatures"
subtitle: "A quadratic moment determines the cost of approaching maximum power"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** Consider the reciprocal engine at temperatures 2 and 1 with the heat of the best direct engine, or its positive cap. Any two distinct prescribed probe temperatures suffice to approach the unrestricted power ceiling. For one-mode probes the rate depends on a quadratic moment at the maximizing contacts. If the moment vanishes, loss $\epsilon$ needs order $\epsilon^{-1}$ probes and order $\epsilon^{-2}$ internal links. Every other fixed pair needs order $\epsilon^{-3}$ probes and order $\epsilon^{-5}$ links. Both possibilities occur strictly between the lead temperatures. A single common temperature leaves a uniform positive gap. With multiple modes per probe, reaching loss of order $N^{-2}$ with $N$ reservoirs takes order $N^3$ modes at a zero of the moment and exponentially many at every other fixed pair.
"""]
base='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/'
def link(m):
    path=m[1]
    return ']('+base+(path[3:] if path.startswith('../') else '2026-12-19-pair/'+path)+')'
for name in ['pair','modes','joint']:
    if name!='pair':parts.append(r'\newpage')
    body=(root/(name+'.md')).read_text()
    parts.append(re.sub(r'\]\(([\w./-]+\.(?:md|py|txt|json))\)',link,body))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(root/'paper.pdf')],input='\n\n'.join(parts),text=True,check=True)
