"""Compile both papers from their local source with Pandoc and pdfLaTeX."""
import re
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
parts = [r'''---
title: "When one edge of a quantum transmission window escapes"
subtitle: "Degree, resonance locations and peak delay at fixed or changing heat"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
---

**AI-assisted research draft for independent review.** For an elastic two-terminal engine we ask how many repeated resonances suffice to approach the direct frontier. A two-edge window and a half-line step have different degree laws. When the heat cap approaches the maximum-power endpoint, we identify the transition between the laws, including a range where minimum degree forces an additional delay cost. The two-edge law also applies to a normalized causal four-port switch.
''']


def link(match):
    p = match[1]
    return "](" + base + (p[3:] if p.startswith("../") else "2026-12-19-moving-edge/" + p) + ")"


for name in ["direct-location.md", "escape-location.md"]:
    text = (here/name).read_text()
    text = re.sub(r"\]\(([\w./-]+\.md)\)", link, text)
    if len(parts) > 1:
        parts.append(r"\newpage")
    parts.append(text)
subprocess.run(["pandoc", "--from=markdown", "--pdf-engine=pdflatex",
                "-o", str(here/"paper.pdf")],
               input="\n\n".join(parts), text=True, check=True)
