"""Adversarial replay. Remove both pattern shortcuts and double three allowances."""
from pathlib import Path
from shutil import copyfile
import subprocess
import sys
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
code = (here / 'middle.cpp').read_text()
a = code.index('   if(m>1){\n     // Remove single swaps')
b = code.index('   if(m<2){commit', a)
code = code[:a] + code[b:]
for old, new in [('+10000;', '+20000;'), ('+8000;', '+16000;'),
                 ('sum+=400;', 'sum+=800;')]:
    assert code.count(old) == 1
    code = code.replace(old, new)
with TemporaryDirectory() as path:
    d = Path(path)
    (d / 'middle.cpp').write_text(code)
    for f in ('middle.py', 'choices.txt'):
        copyfile(here / f, d / f)
    subprocess.run([sys.executable, '-B', str(d / 'middle.py'),
                    '--contacts', str(here.parent / '2026-12-19-contacts')], check=True)
