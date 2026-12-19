"""Rebuild the one-page summary and seven manuscripts."""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from shutil import copyfile

base = Path(__file__).resolve().parent
for name in ('threshold', 'uniform-rates', 'crossover', 'two-crossover',
             'quantization', 'three', 'voltage-resources'):
    run(['pandoc', name+'.md', '--pdf-engine=pdflatex', '-o', name+'.pdf'],
        cwd=base, check=True)
with TemporaryDirectory() as temp:
    run(['pdflatex','-halt-on-error','-interaction=nonstopmode',
         '-output-directory='+temp,'brief.tex'],cwd=base,check=True)
    copyfile(Path(temp)/'brief.pdf',base/'brief.pdf')
