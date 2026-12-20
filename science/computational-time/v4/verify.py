"""Python checks. Use --full to rebuild the independent scheduling experiment."""
import sys,tempfile,platform,subprocess as sp
from pathlib import Path
import scipy,numpy
from argparse import ArgumentParser
p=ArgumentParser(description=__doc__)
p.add_argument('--full',action='store_true')
a=p.parse_args()
home=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError("Enable assertions to run the checks")
print('Python',platform.python_version(),'NumPy',numpy.__version__,'SciPy',scipy.__version__,flush=True)
if a.full:
    with tempfile.TemporaryDirectory() as temp:
        cmd=['g++','-std=c++17','-Wall','-Wextra','-O3','-pedantic','-pthread','stone.cpp','-o',str(Path(temp)/'stone')]
        sp.run(cmd,cwd=home,check=True)
        b=sp.run([cmd[-1]],stdout=sp.PIPE,check=True,cwd=home).stdout
        assert b==(home/'stone.csv').read_bytes(), 'Numerical output differs. Check compiler and standard library versions.'
        print('Rebuilt and matched stone.csv',flush=True)
for f in sorted(home.glob('*_check.py')):
    print('\nRunning',f.name,flush=True)
    sp.run([sys.executable,f.name],cwd=home,check=True)
print('PASS','full' if a.full else 'quick')
