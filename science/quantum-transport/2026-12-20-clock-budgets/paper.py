"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "How many waiting times must change?"
subtitle: "Quantitative limits on exposing irreversibility in finite Markov chains"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** **AI-assisted research draft for independent review.** The [three-state theorem](../2026-12-20-three-clocks/clocks.md) gives a sharp intervention budget for making every transition probability cross stationarity infinitely often. Here we quantify the rate, give an algorithm for integer slowdowns and solve the counting problem for multiple signed observations. The earlier theorem defines $K,H$ and gives the three-state trace formula used below. Equations are numbered locally.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-clock-budgets/"+p)+")"
for name in ["sector","bounded","integers","algorithm","clock-contrast"]:
    if name!="sector":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|dat|pdf|csv))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
