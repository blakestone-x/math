"""Build the manuscript with Pandoc and pdfLaTeX."""
from pathlib import Path
import subprocess

subprocess.run(['pandoc','compact.md','--pdf-engine=pdflatex','-o','compact.pdf'],
               cwd=Path(__file__).resolve().parent,check=True)
