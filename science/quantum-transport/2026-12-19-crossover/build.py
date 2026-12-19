"""Regenerate each paper and the one-page brief."""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
here=Path(__file__).resolve().parent
for name in ('leading','correction','escape','penalty'):
    run(['pandoc',name+'.md','--pdf-engine=pdflatex','-o',name+'.pdf'],cwd=here,check=True)
with TemporaryDirectory() as temp:
    run(['pdflatex','-output-directory='+temp,'-interaction=nonstopmode',
         '-halt-on-error','brief.tex'],cwd=here,check=True)
    (here/'brief.pdf').write_bytes((Path(temp)/'brief.pdf').read_bytes())
