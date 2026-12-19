"""Compile both papers from their local source with Pandoc and pdfLaTeX."""
import re
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
parts = [r'''---
title: "Sharp cost of repeating one resonance"
subtitle: "Leading constants and a strict delay penalty at one location"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** We determine the leading power-loss constant for a two-terminal engine at a fixed interior heat budget and the leading coefficient loss for a normalized four-port switch. The determinant poles may be repeated arbitrarily at one optimized location. We also prove a strict separation in peak delay between one location and unrestricted locations even when the degree is unlimited.
''']


def link(match):
    p = match[1]
    return "](" + base + (p[3:] if p.startswith("../") else "2026-12-19-single-site/" + p) + ")"


for name in ["constant.md", "phases.md", "replay.md"]:
    text = (here/name).read_text()
    text = re.sub(r"\]\(([\w./-]+\.(?:md|py|txt))\)", link, text)
    if len(parts) > 1:
        parts.append(r"\newpage")
    parts.append(text)
subprocess.run(["pandoc", "--from=markdown", "--pdf-engine=pdflatex",
                "-o", str(here/"paper.pdf")],
               input="\n\n".join(parts), text=True, check=True)
