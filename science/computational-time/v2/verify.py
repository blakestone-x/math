"""Rerun deterministic checks. --full also rebuilds the C++ simulation."""
from pathlib import Path
import os,subprocess,sys,tempfile,argparse
base=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--full',action='store_true')
args=parser.parse_args()
if not __debug__: raise RuntimeError('Run without -O to enable assertions.')
def run(*args,checkfile=None):
    output=subprocess.run(args,cwd=base,stdout=subprocess.PIPE,check=True).stdout
    if checkfile:
        if output.splitlines()!=(base/checkfile).read_bytes().splitlines():raise ValueError('Mismatch '+checkfile)
        print('Matched',checkfile,flush=True)
    elif output:
        print(output.decode('utf-8').strip(),flush=True)
if args.full:
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'effects')
        run(os.environ.get('CXX','g++'),'-std=c++17','-O3','-Wall','-Wextra','-pedantic','effects.cpp','-o',exe)
        run(exe,checkfile='effects.csv')
for s in sorted(base.glob('*_check.py')):
    print(s.name,flush=True)
    run(sys.executable,s.name)
run(sys.executable,'summary.py',checkfile='summary.csv')
print('PASS','full' if args.full else 'quick')
