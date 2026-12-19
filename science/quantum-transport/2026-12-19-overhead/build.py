"""Render all seven chapters with web links to the source notes."""
from pathlib import Path
import re
import subprocess

here=Path(__file__).resolve().parent
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else here.name+"/"+p)+")"

for name in ('lower','staggered','joint','overhead','mirror','grid','uniform'):
    body=(here/(name+'.md')).read_text()
    if body.startswith('---\n'):
        meta,body=body[4:].split('\n---',1)
        title=next(line for line in meta.splitlines() if line.startswith('title:'))
    else:
        h,body=body.split('\n',1)
        title='title: "'+h.removeprefix('# ')+'"'
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    header=r'''---
TITLE
date: "19 December 2026"
geometry: margin=0.87in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
 - \usepackage{amsmath}
 - \allowdisplaybreaks
 - \setlength{\emergencystretch}{1.5em}
---

'''.replace('TITLE',title)
    subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(here/(name+'.pdf'))],
                   input=header+body,text=True,check=True)
    print('Built',name,flush=True)
