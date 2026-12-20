"""Replay the modular 26-pole proof with two small changes in a scratch directory."""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
if not __debug__:raise RuntimeError("Enable assertions")
src=Path(__file__).resolve().parent
os.environ['OPENBLAS_NUM_THREADS']='1'
with tempfile.TemporaryDirectory() as folder:
    root=Path(folder)
    def replace(file,old,new):
        data=(src/file).read_text()
        assert data.count(old)==1
        (root/file).write_text(data.replace(old,new))
    replace('moments.py','p=e*e*(e-2*S)**2','p=e*e*(e-2*S)**2-a*a*b*b')
    replace('independent.py','y=(a/E)**2+(b/(E-r))**2',
            'y=np.tan(np.arctan((a/E)**2)+np.arctan((b/(E-r))**2))')
    def run(*args,stdin=None):
        subprocess.run(args,cwd=root,check=True,input=stdin)
    for script in (src/'tails.py',root/'moments.py',src/'guide.py',root/'independent.py'):
        run(sys.executable,'-B',script)
    run('g++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=all',
        src/'rational.cpp','-o','verify')
    run('./verify',stdin=(root/'intervals.dat').read_bytes()+(root/'guide.dat').read_bytes())
