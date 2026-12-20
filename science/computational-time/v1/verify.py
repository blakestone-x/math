"""Use --quick for checks with just Python or no option to regenerate every CSV."""
import argparse, os, subprocess, sys, tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

here=Path(__file__).resolve().parent
def run(*cmd,reference=None):
    print('Starting',*cmd,flush=True)
    output=subprocess.run(cmd,cwd=here,check=True,stdout=subprocess.PIPE).stdout
    if reference is None:
        print(output.decode().strip(),flush=True)
    else:
        expected=(here/reference).read_bytes()
        if expected.splitlines()!=output.splitlines():
            raise ValueError(f'Generated output differs from {reference}. Compare Python, NumPy, compiler and seed versions.')
        print('Matched',reference,flush=True)

def python(script):
    run(sys.executable,script+'.py',reference=script+'.csv')

def four():
    with tempfile.TemporaryDirectory() as temp:
        binary=str(Path(temp)/'quad')
        run(os.getenv('CXX','g++'),'-O3','-std=c++17','-Wall','-Wextra','-pedantic','quad.cpp','-o',binary)
        run(binary,reference='quad.csv')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--quick',action='store_true',help='Skip larger simulations and compilation.')
    args=parser.parse_args()
    if not __debug__:raise RuntimeError('Use an interpreter with assertions enabled.')
    with ThreadPoolExecutor(max_workers=3) as executor:
        jobs=[] if args.quick else [executor.submit(four),executor.submit(python,'gravity'),executor.submit(python,'falsification')]
        for s in ('foundations_check','irreducibility_checks','quantumclocks','supplement_checks'):
            run(sys.executable,s+'.py')
        run(sys.executable,'relativity_check.py',reference='relativity.csv')
        python('quad_summary')
        for job in jobs:job.result()
    print('PASS', 'quick suite' if args.quick else 'full suite',flush=True)
