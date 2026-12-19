"""Regenerate the three papers and one-page brief with Pandoc and pdfLaTeX."""
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
for name in ('contact', 'distinct', 'rational'):
    subprocess.run(['pandoc', name + '.md', '--pdf-engine=pdflatex', '-o',
                    name + '.pdf'], cwd=here, check=True)
with TemporaryDirectory() as tmp:
    subprocess.run(['pdflatex', '-halt-on-error', '-interaction=nonstopmode',
                    '-output-directory=' + tmp, 'brief.tex'], cwd=here, check=True)
    shutil.copyfile(Path(tmp)/'brief.pdf', here/'brief.pdf')
