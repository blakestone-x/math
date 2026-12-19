"""Rebuild the proof and bench note using Pandoc and pdfLaTeX."""
from pathlib import Path
import subprocess

for stem in ('robust','bench'):
    subprocess.run(['pandoc',stem+'.md','--pdf-engine=pdflatex','-o',stem+'.pdf'],
                   cwd=Path(__file__).resolve().parent,check=True)
