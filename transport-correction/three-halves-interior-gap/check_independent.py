#!/usr/bin/env python3
"""Independent directed audit of the alpha=3/2 compact gap and endpoint."""

from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
from math import isqrt
import argparse
import hashlib
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CORE = HERE
CORE_HASH = "68da8a3981ff349bee08f4ab489ba53ab1055db5e347bbaad32910f27b8a56d0"
# The 10,000-cell final recurrence requires the larger directed guard: a
# 100-digit replay crossed zero, while the frozen 160-digit replay is strict.
PREC, TARGET = 160, F(3, 2)
POINTS = (F(37973,15000),F(5),F(10),F(20),F(35),F(60),F(100),F(150),
          F(200),F(250),F(280),F(320),F(360),F(390),F(450),F(499))
MESHES = (2000,)*9+(3000,4000,5000,6000,8000,10000)
CELLS = tuple((a,b,(a+b)/2,n) for a,b,n in zip(POINTS[:-1],POINTS[1:],MESHES))


def down(f):
    with localcontext() as c:
        c.prec, c.rounding = PREC, ROUND_FLOOR
        return +f()


def up(f):
    with localcontext() as c:
        c.prec, c.rounding = PREC, ROUND_CEILING
        return +f()


class I:
    __slots__ = ("lo", "hi")
    def __init__(self, lo, hi=None):
        self.lo, self.hi = lo, lo if hi is None else hi
        assert self.lo <= self.hi
    @classmethod
    def rational(cls, x):
        n,d=Decimal(x.numerator),Decimal(x.denominator)
        return cls(down(lambda:n/d),up(lambda:n/d))
    def __neg__(self): return I(-self.hi,-self.lo)
    def __add__(self,o):
        o=iv(o); return I(down(lambda:self.lo+o.lo),up(lambda:self.hi+o.hi))
    __radd__=__add__
    def __sub__(self,o): return self+(-iv(o))
    def __rsub__(self,o): return iv(o)-self
    def __mul__(self,o):
        o=iv(o)
        ls=[down(lambda a=a,b=b:a*b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        hs=[up(lambda a=a,b=b:a*b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        return I(min(ls),max(hs))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=iv(o); assert o.lo>0; one=Decimal(1)
        return self*I(down(lambda:one/o.hi),up(lambda:one/o.lo))


def iv(x):
    if isinstance(x,I): return x
    if isinstance(x,F): return I.rational(x)
    if isinstance(x,int): return I(Decimal(x))
    raise TypeError(type(x))


def mat(A): return [[I.rational(A[i][j]) for j in range(2)] for i in range(2)]
def det(A): return A[0][0]*A[1][1]-A[0][1]*A[1][0]


def schur(D,B,S):
    delta=det(S); assert S[0][0].lo>0 and delta.lo>0
    inv=[[S[1][1]/delta,(-S[0][1])/delta],
         [(-S[1][0])/delta,S[0][0]/delta]]
    ib=[[sum(inv[i][r]*B[r][j] for r in range(2)) for j in range(2)] for i in range(2)]
    prod=[[sum(B[r][i]*ib[r][j] for r in range(2)) for j in range(2)] for i in range(2)]
    return [[D[i][j]-prod[i][j] for j in range(2)] for i in range(2)]


def certify(core,n,t,tau):
    nodes,diag,off=core.assemble_blocks(n,t,t,TARGET,tangent_tau=tau)
    assert len(nodes)-1>=n and nodes[0]==0 and nodes[-1]==1
    assert F(1,3) in nodes and F(1,2) in nodes and F(2,3) in nodes
    assert set(off)==set(range(len(diag)-1))
    state=mat(diag[0]); mp,md=state[0][0].lo,det(state).lo
    assert mp>0 and md>0
    for j in range(len(diag)-1):
        state=schur(mat(diag[j+1]),mat(off[j]),state); d=det(state)
        assert state[0][0].lo>0 and d.lo>0,(n,t,tau,j)
        mp=min(mp,state[0][0].lo); md=min(md,d.lo)
    return len(nodes)-1,mp,md


def branches(core,n,left,right,tau):
    ra,rb=F(17310783,10**8),F(17310785,10**8); sb=F(1874016010,10**10)
    ba,bb=F(155969842,10**8),F(155969843,10**8)
    nodes=core.make_nodes(n,rb,sb); out={"negative":0,"positive":0,"crossing":0}
    for j,(a,b) in enumerate(zip(nodes[:-1],nodes[1:])):
        if j in (0,len(nodes)-2): continue
        xl=a if b<=F(1,2) else 1-b; xr=b if b<=F(1,2) else 1-a
        phase=("outer" if xr<=ra else "outer_to_free" if xr<=rb else
               "free_or_central" if xr<=sb else "central")
        U=core.potential_upper(xl,phase,ra,rb,ba,bb)
        inside=a>=F(1,3) and b<=F(2,3); W=U+(TARGET if inside else 0)
        c0=(2*tau-8*W)*left-tau*tau; c1=(2*tau-8*W)*right-tau*tau
        if c0<0 and c1<0: out["negative"]+=1
        elif c0>=0 and c1>=0: out["positive"]+=1
        else: out["crossing"]+=1
    assert sum(out.values())==len(nodes)-3
    h=nodes[1]-nodes[0]
    for t in (left,right):
        mass=2*tau*t-tau*tau
        assert t*t-mass==(t-tau)**2 and mass>0
        assert 1-F(4,3)*t*h*h>0
    return out


def synthesis():
    A=F(37973,10000); assert A/TARGET==POINTS[0]
    assert len(CELLS)==15 and all(a<b for a,b in zip(POINTS[:-1],POINTS[1:]))
    rho,sigma,T=F(323),F(276),F(499)
    margin=T-rho*TARGET-25*sigma/T
    assert margin==F(671,998)>0 and 1+25*sigma/T**2>0
    c,d=F(16,3),F(160,3)
    M=[[rho*F(11,400)-1,-c,-d],
       [-c,3*rho-sigma-c*c-576,-c*d],[-d,-c*d,16*sigma-d*d]]
    p1=M[0][0];p2=M[0][0]*M[1][1]-M[0][1]**2
    p3=(M[0][0]*(M[1][1]*M[2][2]-M[1][2]**2)
        -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
        +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
    assert (p1,p2,p3)==(F(3153,400),F(2410541,3600),F(62572,75))
    return margin,(p1,p2,p3)


def strict_sqrt_primary(x,scale):
    n=isqrt(x.numerator*scale*scale//x.denominator)+1
    assert F((n-1)**2,scale*scale)<=x<F(n*n,scale*scale)
    return F(n,scale)


def strict_sqrt_replay(x,scale):
    lo,hi=0,4*scale
    while lo+1<hi:
        mid=(lo+hi)//2
        if F(mid*mid,scale*scale)>x: hi=mid
        else: lo=mid
    assert F((hi-1)**2,scale*scale)<=x<F(hi*hi,scale*scale)
    return F(hi,scale)


def correction_gain():
    N,scale=512,10**6; lam=TARGET; b0=F(77984921,50000000)
    A,D=(2-b0)/8,1+F(5,2)*b0
    def U2(delta):
        z=delta*delta; return (A+D*z)/(F(1,4)-z)**2
    sums=[]
    for sqrtfun,indices in ((strict_sqrt_primary,range(1,N+1)),
                            (strict_sqrt_replay,range(N,0,-1))):
        terms=[]
        for j in indices:
            value=U2(F(j,6*N)); q=sqrtfun(value,scale)
            s=sqrtfun(q*q+lam,scale); terms.append(lam/(q+s))
        sums.append(sum(terms,F(0))/(12*N))
    assert sums[0]==sums[1]; gain=sums[0]
    assert gain>F(41461780,10**9)
    endpoint=-F(2581853,10**6)+gain
    assert endpoint>-F(2540391220,10**9)
    return gain,endpoint


def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--cell",type=int,choices=range(len(CELLS)))
    ap.add_argument("--endpoint-only",action="store_true"); args=ap.parse_args()
    source=CORE/"prototype_hermite_complementarity.py"
    assert hashlib.sha256(source.read_bytes()).hexdigest()==CORE_HASH
    margin,minors=synthesis(); gain,endpoint_value=correction_gain()
    if not args.endpoint_only:
        sys.path.insert(0,str(CORE)); import prototype_hermite_complementarity as core
        indices=[args.cell] if args.cell is not None else range(len(CELLS))
        for i in indices:
            a,b,tau,n=CELLS[i]; counts=branches(core,n,a,b,tau)
            lhs=certify(core,n,a,tau); rhs=certify(core,n,b,tau)
            print("PASS cell",i,a,b,"tau",tau,"n",n,counts)
            print(" left cells/pivot/determinant",*lhs)
            print(" right cells/pivot/determinant",*rhs)
    print("PASS low cutoff",POINTS[0],"high margin",margin)
    print("PASS tail minors",*minors)
    print("PASS gain > 0.041461780 and endpoint > -2.540391220")
    print(" exact gain/endpoint",float(gain),float(endpoint_value))


if __name__=="__main__": main()
