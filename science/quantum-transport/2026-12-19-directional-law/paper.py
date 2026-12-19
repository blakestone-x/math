"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Directional routing at fixed resources"
subtitle: "A sharp power law near Carnot efficiency"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two projections of a directional current suffice to prove the same leading power as for reciprocal scattering at every fixed terminal budget. The first preserves every current and hence every probe balance. The second preserves only a price-weighted sum but respects the simultaneous count of available modes. They apply at different stages of the upper bound. The lower constructions are reciprocal throughout.

For two unit-mode probes the same first correction survives as well. Its proof uses an additional restriction on currents that share a terminal and have the same sign. Each chapter defines its own notation. The arguments build on the earlier proofs linked in the text. This is an AI-assisted research proposal.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-19-directional-law/"+p)+")"
for name in ["law","order"]:
    if name!="law":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
