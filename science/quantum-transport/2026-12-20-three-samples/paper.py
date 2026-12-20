"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Three readings of a chaotic current"
subtitle: "Sharp counts for state recovery under drift, erasures and unknown gain"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** One lead of a static reciprocal network suffices to identify the full state on a designed hyperbolic attractor. Three equally spaced current samples have a Lipschitz inverse. No continuous pair suffices. This answers a different sampling question from unconstrained generic delay embedding.

When $m$ polynomial coefficients are unknown, $b$ indicates unknown nonzero gain, $s$ entries may be replaced at unknown locations and $e$ readings may be missing, the sharp scheduled count is $3+m+b+2s+e$. One device works across any prescribed finite list of such budgets by changing the recording schedule. The proofs assume the [simultaneous approximation theorem](https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-20-dynamics/observer.md) for the instantaneous flat-density Fermi model.

The first two chapters construct the system and compute return entropy and periodic point counts. The third supplies an explicit decoder. Chapters four and five treat unknown gain with drift and missing or corrupted samples. The final three chapters show how to accommodate every combination with one device. Notation is local to each chapter. Performance in calibrated coordinates need not translate to achievable detector resolution. No physical prototype is claimed.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-three-samples/"+p)+")"
for name in ["three","periodic","decode","drift","outliers","headroom","known","simultaneous"]:
    if name!="three":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt))\)",link,body)
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
