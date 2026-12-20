"""Compile the papers with their original equation conventions."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
parts=['''---
title: "Universal local dynamics in passive Fermi networks"
subtitle: "Thermal driving, hyperbolic chaos and observation through one current"
date: "20 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \\usepackage{microtype}
---

**AI-assisted research draft for independent review.** Two fixed leads in any distinct states suffice to approximate every $C^1$ field on a compact box. A simultaneous scalar approximation theorem makes the dynamics observable at a single lead. We construct a chaotic attractor with exactly $k^n-1$ fixed points of the $n$th return and show that almost every choice of five sampling times in an arbitrarily short window identifies the state there.

The first two chapters develop the pinning argument on three-probe rings. The next two build general fields, first with signed pairs and then with fixed leads. The fifth constructs the current observable. The sixth proves the chaotic example and the sampling assertion. The final numerical test concerns a periodic ring. Constants, notation and equation numbers are local to each chapter.

We use the normally hyperbolic graph theorem as in [Fenichel (1979)](https://doi.org/10.1016/0022-0396%2879%2990152-9). The construction requires an ideal infinite spectrum, instantaneous internal equilibration, potentially remote contacts and a constant rescaling of time. It gives no uniform lower bound on signal or speed.''']
base="https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
def link(m):
    p=m[1]
    return "]("+base+(p[3:] if p.startswith("../") else "2026-12-20-dynamics/"+p)+")"
for name in ["ring","interior","universal","arbitrary","observer","chaos","simulation"]:
    if name!="ring":
        parts.append(r"\newpage")
    body=(here/(name+".md")).read_text()
    body=re.sub(r"\]\(([\w./-]+\.(?:md|py|cpp|json|txt|csv|pdf))\)",link,body)
    if name=="simulation":
        body=body.replace("![One simulated cycle at fixed bias](waveform.png)", "")
        body=body.replace("The [trajectory log]",r"\newpage"+"\n\n![One simulated cycle at fixed bias](waveform.png){width=81%}\n\nThe [trajectory log]")
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
