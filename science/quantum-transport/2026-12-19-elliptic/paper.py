"""Rebuild the main paper from Markdown using Pandoc and pdfLaTeX."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
previous=here.parent/"2026-12-19-cubic"
url="https://github.com/blakestone-x/math/blob/f6674c74c604c015dbf8bb5d5ffdcd552f8fff89/science/quantum-transport/2026-12-19-cubic/"
parts=[(here/"opening.md").read_text()]
for name in ("structure","identity","symmetry","height","optimum","references"):
    folder=previous if name in ("structure","identity","symmetry") else here
    body=(folder/f"{name}.md").read_text().strip()
    if folder==previous:
        body=re.sub(r"\]\(([a-z-]+\.md)\)",lambda match:"]("+url+match[1]+")",body)
    if name in ('height','optimum','references'):
        parts.append(r"\newpage")
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o",str(here/"paper.pdf")],
               input="\n\n".join(parts),text=True,check=True)
