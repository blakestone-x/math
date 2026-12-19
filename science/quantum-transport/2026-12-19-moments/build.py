"""Render the technical paper and one-page brief."""
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
folder = here.name if here.name.startswith("20") else "2026-12-19-moments"
header = r"""---
geometry: margin=0.86in
fontsize: 10pt
colorlinks: true
header-includes:
 - \usepackage{microtype}
 - \setlength{\emergencystretch}{3em}
---
**Quantum transport** · 19 December 2026 · AI-assisted research draft for independent review

"""
body = (here/"moments.md").read_text()


def link(m):
    p = m[1]
    return "](" + (base+p[3:] if p.startswith("../") else base+folder+"/"+p) + ")"


body = re.sub(r"\]\(([\w./-]+\.(?:md|py|json|txt))\)", link, body)
subprocess.run(["pandoc", "--from=markdown", "--pdf-engine=pdflatex", "-o", str(here/"paper.pdf")],
               input=header+body, text=True, check=True)
with TemporaryDirectory(dir=here) as tmp:
    subprocess.run(["pdflatex", "-interaction=nonstopmode", "-halt-on-error",
                    "-output-directory", tmp, str(here/"brief.tex")], check=True)
    (Path(tmp)/"brief.pdf").replace(here/"brief.pdf")
