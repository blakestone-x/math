"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "When a passive source destabilizes feedback"
subtitle: "Periodic entropy tests, forced quantum response and a count of growing modes"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Periodic entropy inequalities can force an entire linear response under chemical phase covariance. In the coherent model with instantaneous local fluxes and common equilibrium we count exactly $n$ growing roots for $n$ floating reservoirs connected to fixed leads, with multiplicities. Under reciprocal amplitude scattering and ordinary storage the roots are real. For a directed ring all but one or two can be nonreal. These results concern the linearized continuum model. They do not establish a physical instability of a microscopic thermometer.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-response/"+p)+")"
for name in ["thermal-prior","thermal_clock","source_obstruction","source_rigidity","two-poles","one-pole-gap","pauli","finite-test","exact","multigrowth","passive","count","passive-count","real"]:
    if name!="thermal-prior":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
