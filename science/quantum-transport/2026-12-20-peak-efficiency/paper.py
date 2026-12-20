"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How efficient can an engine be at its own peak power?"
subtitle: "Sharp limits for elastic transport from Bose to Fermi statistics"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** The ideal line bounds efficiency at every positive stationary power setting of an arbitrary fixed Fermi spectrum. For Bose particles the sharp ceiling is the Curzon–Ahlborn efficiency and is never attained in the interior. The comparison concerns independently variable lead potentials. There are different power costs for approaching the limits with a bounded transmission. We give the complete peak-power frontier for Bose particles and for Fermi particles near equal temperatures. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-peak-efficiency/"+p)+")"
for name in ["comparison","efficiency","statistics","efficiency-power","efficiency-step","linear","linear-lift","bose-power","bose-full"]:
    if name!="comparison":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--toc","--toc-depth=1","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
