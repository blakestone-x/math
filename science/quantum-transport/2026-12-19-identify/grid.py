"""Nineteen sample reconstruction. Rational powers and minors, no pole fit."""
import sys,os,json
from itertools import combinations
from math import prod,isqrt,comb
from pathlib import Path
from fractions import Fraction as F
if not __debug__:raise RuntimeError("Enable assertions.")
base=Path(os.getenv("ABSORPTION",Path(__file__).resolve().parents[1]/'2026-12-19-absorption'))
data=json.loads((base/'data.json').read_text(),parse_int=F,parse_float=F)
nom=data[2]
assert all(nom[k]==data[3][k] for k in ["gain","poles","survival","v"])
assert nom["K"]==data[3]["K"]==F(".025") and nom["v"]==F("1.538")
assert nom["survival"]==F(".995") and len(nom["poles"])==3
X=[F(t,1000) for t in (-19995,-4093,-1224,-171,298,544,713,869,1058,1337,1757,2331,3108,4169,5470,6944,8864,12464,28852)]
n=len(X)
s=nom["survival"]
def mul(u,v):
    return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]
def target(x):
    g=nom["gain"]
    u,v=(F(1),g),(F(1),-g)
    q=F(1)
    for a,b,h in nom["poles"]:
        assert h==0 and b
        y=x-a
        q*=y*y+b*b
        u=mul(u,(y,-b));v=mul(v,(y,b))
    return s*(u[1]-v[1])**2/(4*(1+g*g)*q),q
R,B=zip(*map(target,X))
D=[prod(u-v for v in X if v!=u) for u in X]
def solve(A,b):
    m=len(A)
    H=[p+q for p,q in zip(A,b)]
    for j in range(m):
        k=next(i for i in range(j,m) if H[i][j])
        H[k],H[j]=H[j],H[k]
        a=H[j][j]
        H[j]=[t/a for t in H[j]]
        for k in range(m):
            if k!=j and H[k][j]:
                a=H[k][j]
                H[k]=[u-a*v for u,v in zip(H[k],H[j])]
    return [r[m:] for r in H]
def kernel():
    # Denominator, first and second nominal power moment constraints.
    W=[[x**j*b*b/d for x,b,d in zip(X,B,D)] for j in range(6)]
    A=[[w*r**k for w,r in zip(u,R)] for k in (0,1,2) for u in W]
    assert all(sum(p)==0 for p in A)
    A.append([F(1)]*n)
    U=[[F(i==j) for j in range(12)] for i in range(-6,13)]
    H=solve(A,U)
    # Contract each of the two six-column blocks with W.
    return [[sum(r[k+j]*W[j][i] for j in range(6))
             for k in (0,6) for i in range(n)] for r in H]

def ceil(a):
    return F((a*10**12).__ceil__(),10**12)
def sqrt(a):
    return F(isqrt((a*10**24).__floor__())+1,10**12)

def spread(H,eps,kind):
    high=0
    for U,V in combinations(H,2):
        val=0
        for i,r in enumerate(R):
            a=U[i]-V[i];b=U[i+n]-V[i+n]
            if kind==2:
                val+=ceil(eps*abs(a+2*r*b)+(2*r*eps+4*eps**2)*abs(b))
            else:
                # λ = (t_HB + s - t_AB)/2, m* = s λ - |S_HA S_BB - S_HB S_BA|²
                # m*-r²=(r-s/2) δa+(-s/2-r) δb plus a bounded remainder.
                # s/2 δa - s/2 δb - [(s-r) δa + r δb]
                m=sqrt(eps*(1-s+eps))
                p=eps**2+2*sqrt((r+eps)*(s-r+eps))*m+m*m
                val+=ceil(eps*(abs(a/2+(r-s/2)*b)+abs(-a/2-(s/2+r)*b))+p*abs(b))
        high=max(high,val)
    return high

EPS={2:F(".00004"),3:F(".0001")}
DIF={2:F(".12"),3:F(".47")}
def certify():
    assert n==19 and all(x<y for x,y in zip(X,X[1:]))
    H=kernel()
    for idx in (2,3):
        d=spread(H,EPS[idx],idx)
        assert d<DIF[idx]
        print("row",idx,"relative sample spread below",float(d))

if __name__=='__main__':certify()
