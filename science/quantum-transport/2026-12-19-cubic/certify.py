"""Prove existence of an exact polynomial solution in every listed box."""
from pathlib import Path
from math import prod
import json
from fractions import Fraction as F
from system_eq import system

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

def atan_bounds(q):
    s=sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(36))
    return s,s+F(1,73*q**73)

a,b=atan_bounds(5)
c,d=atan_bounds(239)
pi_lo,pi_hi=16*a-4*d,16*b-4*c
S=10**82
T=10**46  # radius T/S
L=10**8   # root grid

def prove(row):
    n=row['n']
    eq,idx,c=system(n)
    x,A=row['x'],row['A']
    N=len(x)
    assert len(eq)==N==len(A) and all(len(z)==N for z in A)
    assert all(type(v) is int for v in x+sum(A,[]))
    v=[0]*N
    J=[[0]*N for _ in range(N)]
    weight=0
    for i,polynomial in enumerate(eq):
        weight=max(weight,sum(abs(w) for w,p in polynomial))
        for w,p in polynomial:
            assert len(p)<=3
            w*=S**(3-len(p))
            v[i]+=w*prod(x[j] for j in p)
            for j,k in enumerate(p):
                J[i][k]+=w*prod(x[q] for q in p[:j]+p[j+1:])
    scale=S**3
    H=max(S,max(map(abs,x))+T)
    for i,r in enumerate(A):
        defect=sum(abs((i==j)*scale-sum(r[k]*J[k][j] for k in range(N))) for j in range(N))
        change=sum(map(abs,r))*6*weight*H*T
        assert 2*(defect+change)<scale
        assert 2*abs(sum(u*y for u,y in zip(r,v)))<T*scale

    def sign(poly,y):
        degree=max(poly)
        def term(j):
            return y**j * L**(degree-j)
        val=sum((S if k==-1 else x[k])*term(j) for j,k in poly.items())
        slack=T*sum(abs(term(j)) for j,k in poly.items() if k!=-1)
        assert abs(val)>slack
        return val>0

    P,Q,D,E,G,B=idx
    roots=row['roots']
    assert len(roots)==4 and x[E[n-1]]>T and x[Q[0]]>T
    for poly,centers in zip(idx,roots):
        assert len(centers)==max(poly)
        assert all(type(y) is int for y in centers)
        assert all(a+2<b for a,b in zip(centers,centers[1:]))
        assert all(sign(poly,y-1)!=sign(poly,y+1) for y in centers)
    rp,rq,rd,re=roots
    assert all(abs(y)+1<L for y in rp)
    assert all(abs(y)-1>L for y in rq)
    assert all(rd[i]+2<re[i]<rd[i+1]-2 for i in range(n-1))
    m=x[B[n-1]]
    assert m>T
    lo,hi=pi_lo*F(m-T,S),pi_hi*F(m+T,S)
    k=10**20
    lower=int(lo*k)
    assert F(lower,k)<lo<hi<F(lower+1,k)
    print(f"n={n}  0.{lower:020} < R < 0.{lower+1:020}   PASS")

if __name__=='__main__':
    rows=json.loads(Path(__file__).with_name('boxes.json').read_text())
    assert [r['n'] for r in rows]==list(range(2,9))
    for row in rows:
        prove(row)
