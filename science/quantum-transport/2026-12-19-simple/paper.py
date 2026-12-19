"""Compile the research notes into one document using Pandoc and pdfLaTeX."""
import re
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
parts = [r'''---
title: "One simple pole with and without balanced probes"
subtitle: "Elastic maximum, reciprocal switches and exclusions for arbitrary backgrounds"
date: "19 December 2026"
geometry: margin=0.87in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
 - \setlength{\emergencystretch}{2em}
---

**AI-assisted research draft for independent review.** The first paper proves an interval of width $10^{-11}$ for the maximum gross power of a one-pole elastic engine. It exhibits reciprocal switches with one simple matrix pole and two probes giving over 12\% more power. The following four notes develop partial obstructions to beating the higher, unrestricted elastic optimum. The last note documents exploratory searches. Equation and section numbers are local to each note.
''']


def link(match):
    p = match[1]
    return "](" + base + (p[3:] if p.startswith("../") else "2026-12-19-simple/" + p) + ")"


for name in ["elastic", "anchor", "kurtosis", "pressure", "narrow", "search"]:
    text = (here/(name+".md")).read_text()
    text = re.sub(r"\]\(([\w./-]+\.(?:md|py|txt|cpp|hpp))\)", link, text)
    if len(parts) > 1:
        parts.append(r"\newpage")
    parts.append(text)
subprocess.run(["pandoc", "--from=markdown", "--pdf-engine=pdflatex",
                "-o", str(here/"paper.pdf")],
               input="\n\n".join(parts), text=True, check=True)
