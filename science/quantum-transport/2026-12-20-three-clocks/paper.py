"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Three holding times expose irreversibility"
subtitle: "A sharp intervention bound for finite continuous-time Markov chains"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** A finite irreducible chain violates detailed balance exactly when lengthening the mean holding times in at most three states can make every transition probability cross its new stationary value infinitely often. The same choice works for the stationary covariance of every ordered pair of nontrivial binary observations. Only the waiting times change. The embedded jump chain stays fixed. Even positive integer multipliers suffice.

The proof selects a three-state trace through a prescribed state, optimizes its coherence and proves simultaneous visibility in the full chain. The remaining chapters compare the affinity bound, give sharp obstructions to fewer changes and verify an integer example. The signs are asymptotic. A damped oscillation can be too small to observe even after a single period. Equation numbers are local to each chapter.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-three-clocks/"+p)+")"
for name in ["clocks","affinity","two","all","real-entry","example"]:
    if name!="clocks":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
