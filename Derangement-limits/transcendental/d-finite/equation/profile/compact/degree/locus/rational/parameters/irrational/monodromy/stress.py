"""Hostile spot checks independent of the bit-sieve implementation."""
from hashlib import sha256
from pathlib import Path
from math import gcd,isqrt
from subprocess import check_output,run
import sys
import masks as M

if not __debug__:raise RuntimeError("Enable assertions")

def intercept(exe,input):
    data=check_output(exe,input=input)
    p=M.p
    # Compare to the older census in the opposite elimination order.
    assert p==293
    rows=sorted((b,c,(-t)%p,1) for t,b,c in (map(int,s.split()) for s in data.splitlines()))
    digest=sha256(repr(rows).encode()).hexdigest()
    assert digest=="d451eedc6e8672f13281a3ecd584787056b251da811a327fcf2b4b8bee81300e"
    print('293 interior triples',len(rows),digest)
    return data

def test(sieve,source):
    # Reversed input order, non-word-aligned box. Include denominators
    # and numerators divisible by primes in the first twenty masks.
    H=557
    dat=Path(source).read_text().splitlines()[::-1]
    tables=[(int(z),s) for z,s in (line.split() for line in dat)]
    def test_fraction(a,d,N):
        return all(d%p==0 or s[a*pow(d,-1,p)%p]=='1' for p,s in tables[:N])
    early=[(a,d) for d in range(1,H+1) for a in range(-H,H+1) if test_fraction(a,d,20)]
    final=[(a,d) for a,d in early if gcd(a,d)==1 and test_fraction(a,d,len(dat))]
    r=run([sieve,str(H)],input='\n'.join(dat),capture_output=True,text=True,check=True)
    assert [tuple(map(int,s.split())) for s in r.stdout.splitlines()]==final
    assert int(r.stderr.split()[-4])==len(early)
    print('reverse sieve',len(early),len(final))

if __name__=='__main__':
    M.read(sys.argv[1])
    assert M.setup(293)
    M.check_output=intercept
    M.masks(sys.argv[2],sys.argv[3])
    for source in sys.argv[5:8]:test(sys.argv[4],source)
    n=1000001**2
    print("split height at least",(isqrt(5*n*n)-n)//2+1)
