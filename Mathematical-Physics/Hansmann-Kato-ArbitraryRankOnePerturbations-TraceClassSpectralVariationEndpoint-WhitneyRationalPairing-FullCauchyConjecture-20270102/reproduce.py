#!/usr/bin/env python3
"""Exact rational audit for the Whitney two-zero product identity.
No external packages; this checks finite algebra only, not the analytic theorem."""
from fractions import Fraction as Q
from dataclasses import dataclass

@dataclass(frozen=True)
class Z:
    x: Q = Q(0)
    y: Q = Q(0)
    def __add__(a,b):
        b = lift(b); return Z(a.x+b.x,a.y+b.y)
    __radd__=__add__
    def __neg__(a): return Z(-a.x,-a.y)
    def __sub__(a,b): return a+-lift(b)
    def __rsub__(a,b): return lift(b)+-a
    def __mul__(a,b):
        b=lift(b); return Z(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x)
    __rmul__=__mul__
    def abs2(a): return a.x*a.x+a.y*a.y
    def __truediv__(a,b):
        b=lift(b); q=b.abs2(); assert q
        return Z((a.x*b.x+a.y*b.y)/q,(a.y*b.x-a.x*b.y)/q)
def lift(x): return x if isinstance(x,Z) else Z(Q(x))
def prod(xs):
    out=Z(Q(1))
    for x in xs: out=out*x
    return out

def verify(support,roots,pairs):
    assert len(support)==len(set(support))==len(roots)
    assert len({i for i,j,l in pairs for i in (i,j)})==2*len(pairs)
    coeff=Q(0); total_cells=Q(0); checks=0
    values={a:Z(Q(1)) for a in support}
    for i,j,l in pairs:
        b,c=roots[i],roots[j]; m=(b.x+c.x)/2
        d=(b.x-c.x)/2;s=l/2
        assert abs(d)<=l/2 and abs(b.y)<l/8 and abs(c.y)<l/8
        assert all(abs(a-m)>=l for a in support)
        assert s+b.y+c.y>=l/4
        coeff+=s+b.y+c.y;total_cells+=l
        for a in support:
            w=a-m; q=w*w-d*d
            r=Z(q-s*s,s*w)/((a-b)*(a-c))
            assert r.abs2()<=1
            values[a]=values[a]*r
            checks+=1
    residues={}
    for a in support:
        # F(z)=P_roots(z)/P_support(z)=1-sum c_a/(z-a)
        den=prod(a-t for t in support if t!=a)
        residues[a]=-prod(a-b for b in roots)/den
        assert (values[a]-1).abs2()<=4
    rhs=-sum((residues[a]*(values[a]-1) for a in support),Z())
    assert rhs==Z(Q(0),coeff)
    assert coeff>=total_cells/4
    return checks,coeff

q=Q
cases=[
    # two repeated real roots in one interior cell, another root at support
    ([q(0),q(4),q(8)],
     [Z(q(3,2)),Z(q(3,2)),Z(q(8))],[(0,1,q(1))]),
    # mixed upper/lower, near-real roots in two different interior gaps
    ([q(0),q(4),q(8),q(12),q(16)],
     [Z(q(3,2),q(1,32)),Z(q(7,4),q(-1,16)),
      Z(q(17,2),q(-1,32)),Z(q(35,4),q(1,64)),Z(q(16))],
     [(0,1,q(1)),(2,3,q(1,2))]),
    # exterior rays, cancellation at one original support point
    ([q(-2),q(-1),q(0),q(1),q(2)],
     [Z(q(-7,2),q(-1,32)),Z(q(-3),q(1,32)),
      Z(q(7,2),q(1,32)),Z(q(15,4),q(-1,64)),Z(q(0))],
     [(0,1,q(1)),(2,3,q(1))]),
    # multiple pairs at precisely one zero, both pole cancellations repeated
    ([q(-4),q(-2),q(2),q(4)],
     [Z(q(-1,2),q(1,32))]*4,[(0,1,q(1)),(2,3,q(1))])
]
n=0
for k,(a,b,p) in enumerate(cases,1):
    c,coef=verify(a,b,p);n+=c
    print("case",k,"exact coefficient",coef,"i ; pointwise checks",c)
print("PASS",len(cases),"global rational residue identities and",n,"pointwise contraction checks.")

