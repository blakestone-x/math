"""Rebuild all three papers using Pandoc and pdfLaTeX."""
from pathlib import Path
import subprocess

base=Path(__file__).resolve().parent
for stem in ('windows','banks','split'):
    subprocess.run(['pandoc',stem+'.md','--pdf-engine=pdflatex','-o',stem+'.pdf'],check=True,cwd=base)
