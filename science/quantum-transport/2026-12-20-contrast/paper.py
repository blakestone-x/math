"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Large autonomous current pulses at constant voltage"
subtitle: "Certified modulation, occupation noise and a test using particle counts"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A two-probe circuit with one mode per port gives a current ratio above 1,105 at fixed lead potentials $-11,+11$ and common temperature 2. It consumes power. Chapters 1 and 2 certify the orbit and observable harmonics. The tighter enclosure in Chapter 4 narrows the ratio to between 1,110 and 1,113.

Chapters 3 and 4 study an additional stochastic model for parallel copies with shared reservoirs. The large pulse is slower but has far smaller phase variance than the same device at a lower voltage. Chapter 5 gives a separate finite-sample test for raw counts from two different integration times. It distinguishes error in the readout from uncertainty in the waveform.

The orbit result is deterministic. The timing and count predictions depend on their respective statistical assumptions. There are no measurements or claims about extractable alternating-current power.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-contrast/"+p)+")"
for name in ["strong","readout","diffusion","timing","counts"]:
    if name!="strong":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
