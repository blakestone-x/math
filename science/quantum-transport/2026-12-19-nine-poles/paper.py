"""Build the manuscripts using Pandoc and pdfLaTeX."""
import re
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
parts = [r'''---
title: "Nine resonances beat the global reciprocal limit"
subtitle: "Directional thermal transport with two one-mode probes"
date: "19 December 2026"
geometry: margin=0.87in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
 - \setlength{\emergencystretch}{2em}
---

**AI-assisted research draft for independent review.** A rational unitary of determinant degree nine exceeds the global reciprocal optimum at the same heat input. The first note gives the construction and proves a uniform self-return margin. The second checks the ideal devices by partial fractions. The third locates the exact model crossing under uniform self-return. The fourth proves global attraction at the selected operating biases under a specified inventory law. The final note documents the numerical search. Equation and section numbers are local to each paper.
''']


def link(match):
    p = match[1]
    return "](" + base + (p[3:] if p.startswith("../") else "2026-12-19-nine-poles/" + p) + ")"


for name in ["design", "residues", "cutoff", "stability", "search"]:
    text = (here/(name+".md")).read_text()
    text = re.sub(r"\]\(([\w./-]+\.(?:md|py|txt|cpp|hpp|json|log))\)", link, text)
    if len(parts) > 1:
        parts.append(r"\newpage")
    parts.append(text)
subprocess.run(["pandoc", "--from=markdown", "--pdf-engine=pdflatex",
                "-o", str(here/"paper.pdf")],
               input="\n\n".join(parts), text=True, check=True)
