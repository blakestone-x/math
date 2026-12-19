"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How fixed engines approach the Carnot power law"
subtitle: "A two-ninths exponent, a mode-count test and a temperature-driven change of partition"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Fix two leads and at least three floating Fermi reservoirs with arbitrary fixed numbers of modes. We propose the sharp first correction to the leading power as the relative Carnot shortfall $\\delta$ vanishes. Divide the power by $K_*\\delta^2$. With three floating probes the first loss has order $\\delta^{2/9}$ or $\\delta^{1/4}$. With four or more it has order $\\sqrt\\delta$. The same constants hold with or without reciprocity. In particular the coefficient at three one-mode probes and two one-mode leads is $38.55653937526\\ldots$, independent of temperature. The proof uses a quantitative description of every near-optimal sequence, then explicitly balances the internal particle and energy flows. Chapter two gives a preliminary construction. The optimal three-probe result follows in chapter three. Each chapter defines its own local normalizations.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-approach/"+p)+")"
for name in ["rigidity","construction","three","interior","weighted-three","constant","weighted"]:
    if name!="rigidity":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
