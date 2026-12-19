"""Compile the study with Pandoc and pdfLaTeX."""
from pathlib import Path
import re
import subprocess
here=Path(__file__).resolve().parent
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
start=base+"2026-12-19-loss/"
parts=['''---
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---
**Quantum transport** · 19 December 2026 · AI-assisted research draft for independent review
''']
for name in ("loss","break_even","bench"):
    if name=="bench":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    def link(m):
        p=m[1]
        return "]("+(base+p[3:] if p.startswith("../") else start+p)+")"
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    if name=="loss":
        table=body[body.index("| Row"):body.index("### What attenuation")].splitlines()
        rows=[s.strip("|").replace("%",r"\%").replace("|","&")+r"\\" for s in table if s.startswith("|") and not s.startswith("|---")]
        compact=r"\begin{center}\footnotesize\begin{tabular}{rrrrrrlrrr}"+"\n"+rows[0]+r"\hline"+"\n"+"\n".join(rows[1:])+r"\end{tabular}\end{center}"
        body=body[:body.index("| Row")]+compact+"\n\n"+body[body.index("### What attenuation"):]
    parts.append(body.strip())
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
