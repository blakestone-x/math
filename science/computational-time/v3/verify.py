"""Run in this directory with Python, NumPy and SciPy. Use --full for C++ checks."""
import sys, subprocess as sp, platform, tempfile
import numpy, scipy
from pathlib import Path
from argparse import ArgumentParser
p=ArgumentParser(description=__doc__)
p.add_argument('--full',action='store_true')
a=p.parse_args()
home=Path(__file__).resolve().parent
assert __debug__, "Verification needs assertions enabled"
print("Python",platform.python_version(),"NumPy",numpy.__version__,"SciPy",scipy.__version__,flush=True)
def act(cmd,**kwargs):
    sp.run(cmd,cwd=home,check=True,**kwargs)
def match(file):
    assert file.read_bytes()==(home/file.name).read_bytes(),f'{file.name} differs from recorded data. Check platform and numerical library versions.'
    print("Matched",file.name,flush=True)
with tempfile.TemporaryDirectory() as temp:
    tmp=Path(temp)
    for f in sorted(home.glob('*_check.py')):
        print('\nRunning',f.name,flush=True)
        args=[sys.executable,f.name]
        special=f.name=='finiteclock_check.py'
        if special:args+=['--save',str(tmp/'finiteclock.csv')]
        act(args)
        if special:match(tmp/'finiteclock.csv')
    if a.full:
        for f in sorted(home.glob('*.cpp')):
            print('\nBuilding and running',f.name,flush=True)
            exe=tmp/f.stem
            act(['g++','-std=c++17','-O3','-pthread','-Wall','-Wextra','-pedantic',f.name,'-o',str(exe)])
            target=tmp/(f.stem+'.csv')
            if (home/target.name).exists():
                with target.open('wb') as out:act([str(exe)],stdout=out)
                match(target)
            else:act([str(exe)])
print("PASS","full" if a.full else "quick")
