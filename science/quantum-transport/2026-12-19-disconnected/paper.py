"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Disconnected pairs suffice"
subtitle: "Sharp costs in probes, modes and energy bands"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A reciprocal engine with two unit-mode leads at temperatures 2 and 1 can approach the entire matched-heat ceiling with disjoint pairs of floating probes. Each probe meets one lead and at most one other probe. Even with temperatures strictly between 1 and 2, this restriction costs no limiting power. It does slow convergence. With at most $N$ probes, $M$ total probe modes and $B$ consecutive energy bands, the least loss has order $\\max\\{N^{-2},M^{-1/2},B^{-2}\\}$. If each probe must have one mode it has order $\\min(N,B)^{-1/2}$. The construction uses a signed decomposition into groups of four contact bins. A second obstruction applies to all forests and depends on their diameter. The chapters give the existence argument, the sharper geometry and grouping rule, the forest bound, a one-mode construction and the two joint resource laws.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-disconnected/"+p)+")"
for name in ["pairs","cone","diameter","bands","matching","intervals","variation"]:
    if name!="pairs":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
