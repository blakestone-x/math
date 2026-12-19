"""Regenerate the brief and two papers with Pandoc and pdfLaTeX."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import shutil

here = Path(__file__).resolve().parent
for name in ('frontier','review'):
    subprocess.run(['pandoc',name+'.md','--pdf-engine=pdflatex','-o',name+'.pdf'],
                   cwd=here,check=True)
with TemporaryDirectory() as tmp:
    subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode',
                    '-output-directory='+tmp,'brief.tex'],cwd=here,check=True)
    shutil.copyfile(Path(tmp)/'brief.pdf',here/'brief.pdf')
