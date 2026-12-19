"""Compile the thermal arguments with Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
root=Path(__file__).resolve().parent
parts=[r"""---
title: "Temperature and link costs at matched heat"
subtitle: "How probe temperatures, modes and internal links set the power loss"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** We consider a reciprocal heat engine at temperatures 2 and 1, with one mode per lead and individually balanced Fermi probes. Fix the heat input of the best direct engine or impose the corresponding positive cap. With $N$ one-mode probes, approaching the unrestricted power limit to within order $N^{-2}$ requires maximum temperature at least of order $N^2$. If the internal graph uses only linearly many links this requirement grows to order $N^3$. Both bounds can be achieved. We give joint laws covering all intermediate link and temperature ceilings, and arbitrary mode counts without a link restriction.
"""]
base='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/'
def link(m):
    path=m[1]
    return ']('+base+(path[3:] if path.startswith('../') else '2026-12-19-thermal/'+path)+')'
for name in ['thermal']:
    body=(root/(name+'.md')).read_text()
    parts.append(re.sub(r'\]\(([\w./-]+\.(?:md|py|txt|json))\)',link,body))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(root/'paper.pdf')],input='\n\n'.join(parts),text=True,check=True)
