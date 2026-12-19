"""Rebuild the paper with Pandoc and pdfLaTeX."""
from pathlib import Path
import subprocess
import re
here=Path(__file__).resolve().parent
repo="https://github.com/blakestone-x/math/blob/"
base="/science/quantum-transport/"
parts=[]
for name in ("opening","roots","poles","pole-map","disk","endpoint","verification"):
    body=(here/f"{name}.md").read_text().strip()
    def link(m):
        target=m[1]
        if target.startswith('../'):
            return ']('+repo+'ed8d65f3f22673f0cce9cbad23dcc0d6e99ccef4'+base+target[3:]+')'
        return ']('+repo+'main'+base+'2026-12-19-geometry/'+target+')'
    body=re.sub(r'\]\(([.\w/-]+\.md)\)',link,body)
    if name=="roots":
        parts.append(r"\newpage")
    parts.append(body)
subprocess.run(["pandoc","--from=markdown","--pdf-engine=pdflatex","-o","paper.pdf"],
               cwd=here,input="\n\n".join(parts),text=True,check=True)
