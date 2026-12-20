"""Reproduce the computations for this release. Start with --bridge for stdlib only."""
from pathlib import Path
import subprocess
import sys
import argparse

here=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--bridge',action='store_true',help='Run only the three exact design checks')
args=parser.parse_args()

def test(path,output,*opts,exact=True):
    p=here/path
    got=subprocess.check_output([sys.executable,'-B',p.name,*opts],cwd=p.parent,text=True)
    if exact:
        if got!=(p.parent/output).read_text():
            raise ValueError(f'{path} output differs from {output}\n{got}')
    else:
        print(got.strip())
    print('PASS',path,flush=True)

for f in ('lower','interval','smooth'):
    test('bridge/'+f+'.py',f+'.txt')
if not args.bridge:
    test('cut/check.py','checked.txt')
    test('coefficients.py','coefficients.txt')
    test('screen.py','screen.txt','--self-test')
    test('finite_record.py','finite_record.txt','--self-test')
    test('demo/check.py','results.txt',exact=False)
    test('bridge/chain/check.py','results.txt',exact=False)
print('All requested checks passed. Analytic arguments require independent review.')
