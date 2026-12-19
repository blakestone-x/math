"""Rational-containment quadrature of switch moments. Standard library only."""
from fractions import Fraction as F
from math import isqrt
from itertools import combinations
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Assertions required")

# Chebyshev-like integers. Only their rational moments and absolute weights matter.
NX=10000
NODES=(-9985, -9923, -9812, -9651, -9442, -9187, -8885, -8540, -8151, -7723, -7255,
       -6752, -6215, -5647, -5051, -4429, -3786, -3124, -2446, -1756, -1057, -353,
       353, 1057, 1756, 2446, 3124, 3786, 4429, 5051, 5647, 6215, 6752,
       7255, 7723, 8151, 8540, 8885, 9187, 9442, 9651, 9812, 9923, 9985)
S=10**36
S2=S*S
N=len(NODES)
def rule():
    # Integrate the cardinal polynomial exactly on [-1,1], then round down.
    weights=[]
    for xi in NODES:
        p=[1]
        denom=1
        for xj in NODES:
            if xj!=xi:
                p=[a*NX-b*xj for a,b in zip([0]+p,p+[0])]
                denom*=xi-xj
        weights.append(sum(F(2*t,(j+1)*denom) for j,t in enumerate(p) if j%2==0))
    for j in range(N):
        assert sum(w*t**j for w,t in zip(weights,NODES))==(F(2*NX**j,j+1) if j%2==0 else 0)
    assert all(w>0 for w in weights)
    return [(w*S).__floor__() for w in weights]

WEIGHTS=rule()

def fermi(y,q):
    # y/q is the logit. Approximate the exponential on [0,1], then square.
    a=abs(y)
    assert a<=128*q
    e=t=S
    for k in range(1,36):
        t=t*a//(k*128*q)
        e+=t
        if not t:
            break
    for k in range(7):
        e=e*e//S
    b=S2//(S+e)
    return b if y>=0 else S-b



R=10**12
Z=10**12
EPS=F(0)


def load(case):
    return json.loads(Path(__file__).with_name('inputs.json').read_text(),parse_float=F)[case]


def certify(d):
    assert len(d['angles'])==len(d['roots'])==3
    unique=set()
    D=0
    for g,G,copies in zip(d['angles'],d['roots'],(2,1,d['m']-1),strict=True):
        assert abs(g)<=6
        for x,y in G:
            assert abs(y)>F(1,100)
            unique.add((x,abs(y)))
            D+=copies
    assert sum(map(len,d['roots']))<=24
    print('distinct',len(unique),'determinant',D)
    return min(g for x,g in unique)


def scaled(x,m):
    n=x*m
    assert int(n)==n
    return int(n)


def form(d):
    groups=[]
    for g,G in zip(d['angles'],d['roots']):
        q=isqrt((S2/(1+g*g)).__floor__())
        groups.append((q,(q*g).__floor__(),
                       [(scaled(F(a),R),scaled(F(b),R)) for a,b in G]))
    v=d['v']
    a,b,c,e=d['center']
    states=[(v,F(1,2)),(a,b),(c,e),(v,F(1))]
    return groups,[(scaled(i,Z),scaled(j,Z)) for i,j in states]


def safe(c,h,q,groups):
    # Disk radius 4h/q. Bound the sum of radius/distance to all resonance centers.
    if 4*h>q:return False
    s=0
    for _,_,G in groups:
        for a,b in G:
            dist=isqrt((c*R-a*q)**2+(b*q)**2)
            s+=1+4*h*R*1000000//dist
    return s<=800000


def cmul(u,v):
    a,b=u
    c,d=v
    return (a*c-b*d)//S,(b*c+a*d)//S


def coeff(x,q,groups):
    # Produce (A/Delta,B/Delta) from the two scalar eigenvalues in each filter.
    out=[]
    for a,b,G in groups:
        t=[(a,b),(a,-b)]
        for p,r in G:
            X=x*R-p*q
            Y=abs(r)*q
            D=X*X+Y*Y
            U=((X*X-Y*Y)*S//D,-2*X*Y*S//D)
            t[r<0]=cmul(t[r<0],U)
        (c,d),(e,f)=t
        out.extend([((d-f)//2,(e-c)//2),((c+e)//2,(d+f)//2)])
    return out


def sq(z):
    a,b=z
    return (a*a+b*b)//S


def weights(x,q,m,groups):
    s,t,w,v,u,r=coeff(x,q,groups)
    a=cmul(t,w)
    def gap(p,z):
        return tuple((b-c)//m for b,c in zip(p,z))
    off=gap(a,u)
    diag=tuple(b+c for b,c in zip(u,off))
    aa=gap(v,r)
    bb=gap(cmul(cmul(t,t),v),r)
    return (sq(s),sq(t),sq(cmul(s,w)),sq(cmul(cmul(s,t),v)),
            sq(off),sq(diag),sq(aa),sq(bb),sq(w),sq(u))


# H=0, A=1, B=2, C=3. Each physical edge is represented by a symmetry class.
# The first six terms have a current and derivative. Last u is internal only.
CUR=((0,0,2),(1,0,3),(2,1,3),(3,2,3),(4,1,2),(5,1,2),(9,1,2))
DER=((0,2),(2,1),(3,2),(4,1),(4,2),(5,1),(5,2),(6,1),(7,2),(0,0),(1,0),(1,3),(2,3),(3,3))


def integrate(d):
    groups,states=form(d)
    m=d['m']
    total=[[0,0] for _ in CUR]+[[0,0,0] for _ in DER]
    panels=[]
    def panel(c,h,q):
        if not safe(c,h,q,groups):
            panel(2*c-h,h,2*q)
            panel(2*c+h,h,2*q)
            return
        a=NX*q
        T=[[0,0] for _ in CUR]+[[0,0,0] for _ in DER]
        W=[0]*10
        for node,wt in zip(NODES,WEIGHTS):
            x=NX*c+h*node
            p=weights(x,a,m,groups)
            for j,z in enumerate(p):
                W[j]+=wt*z
            f=[fermi(a*b+x*e,a*Z) for b,e in states]
            g=[z*(S-z)//S for z in f]
            for j,(t,u,v) in enumerate(CUR):
                y=wt*p[t]*(f[u]-f[v])
                T[j][0]+=y
                T[j][1]+=y*x
            for j,(t,u) in enumerate(DER,len(CUR)):
                y=wt*p[t]*g[u]
                T[j][0]+=y
                T[j][1]+=y*x
                T[j][2]+=y*x*x
        for t,b in zip(total,T):
            for j,z in enumerate(b):
                t[j]+=z*h//(q*S2*a**j)
        panels.append((F(c-h,q),F(c+h,q),tuple(b//(2*S) for b in W)))
    panel(0,80,1)
    assert len(panels)<50000
    return panels,[[F(v,S) for v in row] for row in total]
