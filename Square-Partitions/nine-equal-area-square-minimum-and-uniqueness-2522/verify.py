#!/usr/bin/env python3
"""Run the five pinned arithmetic checks and the strict cutoff comparisons."""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
from math import factorial
import subprocess,sys

HERE=Path(__file__).resolve().parent
INPUTS=[
    (2495,7,'nine-equal-area-square-six-constructions-2495',
     'b8d06af919194056a6b7cea24dcaf36677641811109ec74a6e5583e8e03965dc'),
    (2498,33,'nine-equal-area-square-stationary-forks-2498',
     '44009b18ea75e02c7345cbe8f223a217a14d1182ea324c7bb83734ff265beb69'),
    (2504,20,'nine-equal-area-square-connected-chamber-topology-2504',
     '2b31d72b05d2ba1e50a92e740cf3aa95617a5d3e13fbe189902c71e1826ef6c9'),
    (2509,4,'nine-equal-area-square-pressure-bridge-2509',
     '2aa19bacbb880e46515c539dc4d8b4bd56eb6eae1f206b8b3aced0f928327e07'),
    (2514,40,'nine-equal-area-square-repeated-label-reduction-2514',
     '35247efebca60dd1504ac1e01edb4240720ba03552b0842728af05eed451df56'),
]

def read(n,count,slug,digest):
    manifest=(HERE/f'{n}.sha256').read_bytes()
    assert sha256(manifest).hexdigest()==digest
    files={name:h for h,name in (s.split()for s in manifest.decode('ascii').splitlines())}
    assert len(files)==count
    candidates=[HERE.parent/slug,HERE.parent/f'freeze_{n}'/slug,HERE.parent.parent/f'freeze_{n}'/slug]
    path=next(d for d in candidates if d.is_dir())
    for name,h in files.items():
        assert name==Path(name).name
        assert sha256((path/name).read_bytes()).hexdigest()==h,(n,name)
    print(n,count,'files verified; theorem',files['theorem.md'],flush=True)
    return path

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    paths={row[0]:read(*row)for row in INPUTS}
    for file in ('system9.py','exact9.py'):
        assert (paths[2495]/file).read_bytes()==(paths[2498]/file).read_bytes()
    assert (paths[2509]/'2498.sha256').read_bytes()==(HERE/'2498.sha256').read_bytes()
    for n,path in paths.items():
        prog='upper9' if n==2495 else 'verify'
        raw=subprocess.run([sys.executable,'-E','-s','-B',prog+'.py'],cwd=path,
                           stdout=subprocess.PIPE,check=True).stdout
        assert raw==(path/(prog+'.txt')).read_bytes(),n
        if n==2495:
            lines=raw.decode('ascii').splitlines()
            i=lines.index('forks (1, 3)')
            prefix='length between consecutive multiples of 1e-24: '
            assert lines[i+2].startswith(prefix)
            N=int(lines[i+2][len(prefix):])
            assert N==3900960118029777144210855
        print(n,prog,'replay matched',flush=True)
    lo=F(N,10**24); hi=F(N+1,10**24)
    assert F(0)<lo<hi<F(3901,1000)<F(39011,10000)
    assert F(23702880,10**6)<3*(4+lo)<3*(4+hi)<F(23702881,10**6)
    assert F(315,100000)<F(32,10000)<F(33,10000)<F(4,100)
    assert F(29,4)>6>F(11,5) and F(29,4)>F(2585,1000)
    print('adjacent interval N/1e24 to (N+1)/1e24, N =',N)
    print('lower bound on clearance below 3.901:',F(3901,1000)-hi)
    print('four sides times 9! =',4*factorial(9))
    print('PASS arithmetic replay; analytic proofs required separately')

if __name__=='__main__':main()

