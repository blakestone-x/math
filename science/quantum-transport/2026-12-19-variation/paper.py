"""Build paper.pdf and the single-page brief.pdf. Requires Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
import tempfile

here=Path(__file__).resolve().parent
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-variation/"+p)+")"
body=(here/"gamma.md").read_text()
body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
title,body=body.split("\n",1)
header=r'''---
title: "TITLE"
subtitle: "One channel, variable voltage and a bound on total spectral variation"
geometry: margin=0.85in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
 - \usepackage{amsmath}
 - \allowdisplaybreaks
 - \setlength{\emergencystretch}{1.5em}
---

'''.replace('TITLE',title.removeprefix('# '))
subprocess.run(['pandoc','--from=markdown','--pdf-engine=pdflatex','-o',str(here/'paper.pdf')],
               input=header+body,text=True,check=True)
with tempfile.TemporaryDirectory() as root:
    output=Path(root)
    subprocess.run(['pdflatex','-interaction=batchmode','-halt-on-error',
                    '-output-directory='+root,str(here/'brief.tex')],check=True,cwd=here)
    log=(output/'brief.log').read_text(errors='replace')
    assert '1 page,' in log and 'Overfull' not in log
    (here/'brief.pdf').write_bytes((output/'brief.pdf').read_bytes())
