"""Exact certificates of complex pole disks and reciprocal interlacing.
Run from a release next to 2026-12-19-cubic, using its box certificates.
No floating point arithmetic. Requires Python standard library only.
"""
from pathlib import Path
from math import comb, isqrt
import sys
import json

if not __debug__:
    raise RuntimeError("Enable assertions.")

here=Path(__file__).resolve().parent
folder=here.parent/'2026-12-19-cubic'
sys.path.insert(0,str(folder))
from certify import prove, system, S, T, L

Z=10**30       # complex root grid
R=10**15       # radius R/Z


def reciprocal(row):
    p,q,*_=row['roots']
    a=sorted([x for x in p if x>1],reverse=True)
    b=sorted([x for x in q if x>1])
    assert len(a)==len(b)+1==row['n']//2
    for j,v in enumerate(b):
        assert (a[j]-1)*(v-1)>L**2
        assert (a[j+1]+1)*(v+1)<L**2
    _,(P,Q,*_),_=system(row['n'])
    c=row['x']+[S]
    lo=sum(c[k] for k in P.values())-(len(P)-1)*T
    mid=sum(c[k] for k in Q.values())
    assert lo>mid+len(Q)*T and mid>len(Q)*T


def disk(row,point):
    """Expand S Z^n Delta^#((x+iy+R u)/Z). Linear term dominates on |u|=1."""
    x,y=point
    n=row['n']
    assert x*x+y*y<(Z-R)**2 and y>R
    _,(_,_,D,E,*_),_=system(n)
    c=row['x']+[S]
    powers=[(1,0)]
    for _ in range(n):
        a,b=powers[-1]
        powers.append((a*x-b*y,a*y+b*x))
    # Bound total omitted coefficient uncertainty by evaluation on the unit disk.
    error=n*T*Z**n
    dominant=None
    for j in range(n+1):
        real=imag=0
        for k in range(j,n+1):
            a,b=powers[k-j]
            if k in D:
                coeff=c[D[k]]
            else:
                coeff=c[E[k]]
                a,b=b,-a
            weight=coeff*comb(k,j)*Z**(n-k)*R**j
            real+=a*weight
            imag+=b*weight
        if j==1:
            dominant=max(abs(real),abs(imag))
        else:
            error+=abs(real)+abs(imag)
    assert error<dominant,(n,point)


def check(row,points):
    prove(row)
    reciprocal(row)
    n=row['n']
    assert len(points)==(n+1)//2
    assert all(type(x) is int and type(y) is int for x,y in points)
    assert all(x>R for x,y in points[:n//2])
    assert n%2==0 or points[-1][0]==0
    assert all(y+2*R<t for (_,y),(_,t) in zip(points,points[1:]))
    for point in points:
        disk(row,point)
    # Verify that a circle enclosing every root lies below the half-power point.
    r=max(isqrt(x*x+y*y)+R+1 for x,y in points)
    assert r<Z
    _,(P,Q,*_),_=system(n)
    c=row['x']+[S]
    p=sum((c[k]+T)*r**j*Z**(n-j) for j,k in P.items())
    q=sum((c[k]-T)*r**j*Z**(n-j) for j,k in Q.items())
    assert p<q and r*L>(max(row['roots'][0])+1)*Z
    print(f"  PASS reciprocal interlacing and {n} simple disk roots, radius 1e-15, below half-power radius")


if __name__=='__main__':
    rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
    points=json.loads((here/'pole_centers.json').read_text())
    assert len(points)==len(rows)==19
    assert [r['n'] for r in rows]==list(range(2,21))
    for row,p in zip(rows,points):
        check(row,p)
