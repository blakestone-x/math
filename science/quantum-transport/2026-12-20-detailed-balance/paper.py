"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Detecting detailed balance through thermal transients"
subtitle: "Diagonal scaling, sign changes and the role of graph parity"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** For a grounded irreducible probe matrix, internal detailed balance holds exactly when every positive storage scaling gives real spectrum. If balance fails, three indices suffice for a complex pair after Schur reduction. In a coherent continuum feedback model this gives a second characterization. A positive spatial average or a finite temporal combination can change sign infinitely often before a voltage pulse exactly on the unbalanced side. No such sign test indicates genuine physical anticipation.

The first chapter treats the matrix problem. The second proves nonlinear visibility and a polynomial sign lemma. The last two give sufficient and obstructing conditions for an individual probe without filtering. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-detailed-balance/"+p)+")"
for name in ["matrix","signs","odd-cycle","bipartite"]:
    if name!="matrix":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
