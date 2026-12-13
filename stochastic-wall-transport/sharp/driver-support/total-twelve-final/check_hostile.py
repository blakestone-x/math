#!/usr/bin/env python3
"""Independent finite checks for the final total-support-12 rank obstruction."""

from collections import defaultdict
from itertools import product

import sympy as sp


P=((0,4,4),)
Q=((0,21,45),)
D=((1,-4,-4),(1,4,4))
A=((11,-16,8),(11,-8,16),(11,8,-16),(11,16,-8))
B=((1,-45,-21),(1,-21,-45),(1,21,45),(1,45,21))


def neg(p): return tuple(-x for x in p)
def add(p,q): return tuple(x+y for x,y in zip(p,q))
def sub(p,q): return tuple(x-y for x,y in zip(p,q))
def mul(c,p): return tuple(c*x for x in p)
def signed(S): return tuple(S)+tuple(neg(p) for p in S)
def norm2(p): return sum(x*x for x in p)


def unique_cross_sums(S,T):
    buckets=defaultdict(list)
    for p,q in product(signed(S),signed(T)):
        buckets[add(p,q)].append((p,q))
    assert all(len(v)==1 for v in buckets.values())
    return buckets


def cross_sums(S,T):
    buckets=defaultdict(list)
    for p,q in product(signed(S),signed(T)):
        buckets[add(p,q)].append((p,q))
    return buckets


def carrier_support(S,p):
    """Reality-compatible carriers after multiplication by exp(-ip.x)."""
    SS=set(signed(S)); result=set()
    for s in SS:
        k=sub(s,p)
        if add(neg(k),p) in SS:
            result.add(k)
    return result


def main():
    shells={name:norm2(S[0]) for name,S in
            (("P",P),("Q",Q),("D",D),("A",A),("B",B))}
    assert shells=={"P":32,"Q":2466,"D":33,"A":441,"B":2467}

    # Each unique cross sum forces its individual complex coefficient inner
    # product to vanish in the pointwise orthogonality identity.
    for S,T in ((P,Q),(P,B),(Q,D),(Q,A)):
        unique_cross_sums(S,T)
    # Q x B is not globally collision-free.  Check that every Fourier key
    # containing either outer B line is nevertheless unique in the FULL
    # cross table, so it cannot cancel against a middle-line contribution.
    qb=cross_sums(Q,B)
    for outer in (B[0],B[3]):
        for qv,bv in product(signed(Q),signed((outer,))):
            assert qb[add(qv,bv)]==[(qv,bv)]

    # The double really contributes four mutually orthogonal nonzero real
    # coefficient directions when both advertised lines have nonzero energy.
    p0,p1=D
    internal=(mul(2,p0),mul(2,p1),add(p0,p1),sub(p0,p1))
    canon=lambda x: min(x,neg(x))
    assert len({canon(x) for x in internal})==4

    p=P[0]; q=Q[0]
    r=(1,0,0); r1=(11,-12,12); r2=(11,12,-12)
    assert set(carrier_support(D,p))==set(signed((r,)))
    assert set(carrier_support(A,p))==set(signed((r1,r2)))
    assert set(carrier_support(B,q))==set(signed((r,)))
    assert norm2(r)==1 and norm2(r1)==norm2(r2)==409

    # The two outer B lines have coefficients orthogonal to both P and Q;
    # advertised nonzero energy therefore makes B_R nonzero.
    assert B[0] not in (add(r,q),sub(r,q))
    assert B[3] not in (add(r,q),sub(r,q))

    # Hostile-check the zero-set-free determinant algebra symbolically.
    t1,t2,r_1,r_2,s_1,s_2=sp.symbols("t1 t2 r1 r2 s1 s2")
    det=r_1*s_2-r_2*s_1
    tr=t1*r_1+t2*r_2; ts=t1*s_1+t2*s_2
    assert sp.expand(tr*s_2-r_2*ts-t1*det)==0
    assert sp.expand(r_1*ts-tr*s_1-t2*det)==0

    # Unique doubled frequencies prevent cancellation in d^2+a^2.
    buckets=defaultdict(list)
    for tag,S in (("d",signed((r,))),("a",signed((r1,r2)))):
        for u,v in product(S,S):
            buckets[add(u,v)].append((tag,u,v))
    assert buckets[mul(2,r1)]==[("a",r1,r1)]
    assert buckets[mul(2,r2)]==[("a",r2,r2)]
    assert buckets[mul(2,r)]==[("d",r,r)]

    print("PASS P-Q/P-B/Q-D/Q-A and outer-B cross-sum uniqueness")
    print("PASS double dimension keys and exact carrier supports")
    print("PASS Laurent determinant identities and unique doubled frequencies")


if __name__=="__main__":
    main()
