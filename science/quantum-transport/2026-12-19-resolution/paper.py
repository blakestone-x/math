"""Rebuild brief.pdf and paper.pdf from the checked-in figure and texts.

The prerequisites are Pandoc, pdfLaTeX, Latin Modern and the LaTeX packages
specified in the two source documents. Run from this directory or elsewhere.
"""
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = "https://github.com/blakestone-x/math/blob/main/science/quantum-transport/"
local = base + "2026-12-19-resolution/"


def rewrite(match):
    path = match[1]
    return "](" + (base + path[3:] if path.startswith("../") else local+path) + ")"


def build(name, source):
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        (folder/(name+'.tex')).write_text(source)
        for image in ('resolution.png','sampling.png','width.png'):
            shutil.copyfile(here/image,folder/image)
        for _ in range(2):
            p = subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode',name+'.tex'],
                               cwd=folder,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                               text=True,errors='replace')
            if p.returncode:
                raise RuntimeError(p.stdout[-3000:])
        lines = p.stdout.splitlines()
        for i,line in enumerate(lines):
            if any(t in line for t in ('Overfull', 'LaTeX Warning:', 'Output written')):
                print(' '.join(lines[i:i+2]))
        shutil.copyfile(folder/(name+'.pdf'),here/(name+'.pdf'))


def paper():
    parts = []
    for name in ('opening','resolution','samples','blur','uniform'):
        body = (here/(name+'.md')).read_text().strip()
        body = re.sub(r'\]\(([\w./-]+\.(?:md|py|txt))\)',rewrite,body)
        for heading in ('### The cost of detecting smaller defects','## 6. Independent numerical comparisons'):
            body = body.replace(heading,r'\clearpage'+'\n\n'+heading)
        if name!='opening':
            parts.append(r'\clearpage')
        parts.append(body)
    return subprocess.run(['pandoc','-f','markdown','-t','latex','--standalone'],
                          cwd=here,input='\n\n'.join(parts),capture_output=True,text=True,check=True).stdout


if __name__ == '__main__':
    build('brief',(here/'brief.tex').read_text())
    build('paper',paper())
