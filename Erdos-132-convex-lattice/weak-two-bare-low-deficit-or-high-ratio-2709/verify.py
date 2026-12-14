#!/usr/bin/env python3
"""Finite arithmetic role diagnostics for theorem 2709."""
from itertools import combinations, product
from random import Random

# Low-band equality shapes: exactly one nonstar (0), two bare components,
# all other components multiedge stars. Read each jump from its cyclic tail.
tested=q0=wrap=0
for k in range(3,8):
    for bare in combinations(range(1,k),2):
        B=set(bare)
        available=[i for i in range(k) if i in B and (i+1)%k in B]
        assert len(available)<=1
        for q in (0,1):
            for occupied in combinations(range(k),q):
                O=set(occupied)
                for double in product((0,1),repeat=len(available)):
                    full={i for i,f in zip(available,double) if f}
                    if O&full:
                        continue
                    for z0 in (0,1,2):
                        for empty in combinations(set(range(k))-O-full,z0):
                            Z=set(empty)
                            for u,i in product(range(3),repeat=2):
                                if u+i+2*q+z0!=len(full)+1:
                                    continue
                                tested+=1
                                uncovered=len({k-1,0}-O-Z)
                                if u<uncovered:
                                    continue
                                assert q==i==0 and len(full)==1 and u+z0==2
                                q0+=1
                                # At least one mixed ownership case uses
                                # the nonstar terminal at the half-period wrap.
                                wrap+=k-1 in Z or (k-1 not in Z and u>0)
assert tested and q0 and wrap
print("two-bare low-band role checks",tested,"forced no-cut pin-free",q0,
      "wrap",wrap)

# Paired actual doubles J_A, J_B are common-support competitors of the
# external opposite-shore bare nominee. Keep only masks respecting the
# same-support cap; the within-jump and surplus refund are distinct.
ref=0
for internal in (0,1):
    for other in (0,1,2):
        for xA,xB,single in product(range(2),repeat=3):
            if other and single:
                continue
            if internal and (xA or xB):
                continue
            if not other and xA+xB+single>2:
                continue
            if other and xA+xB>1:
                continue
            # Nominal internal 1; other empty allowance two, or one
            # potential cross-double bare surcharge when nonempty.
            budget=1+(1 if other else 2)
            spend=internal+xA+xB+single
            assert spend<=budget-1
            ref+=1
print("disjoint internal/mate refund checks",ref)

# High branch: missing at most one defect, actual stars/nonstars/bare
# labels on a cycle. In the sole-pin shape a nonstar owns both occupied
# sides (F1), thus these two occupied incidences cannot be bare overruns.
rng=Random(2709)
high=pins=boundary=0
def high_ledger(typ,occupied,defect):
    global high,pins,boundary
    k=len(typ)
    a=typ.count(1)
    R=typ.count(2)
    assert R>=1 and typ.count(0)==2
    q=sum(occupied)
    assert defect in ("none","empty","hidden","pin","arm","mark","step")
    z,u,i=(int(defect==x) for x in ("empty","hidden","pin"))
    if (defect=="empty" and q==k) or (defect in ("arm","step") and q==0):
        return
    if i and not all(occupied[j-1] and occupied[j]
                     for j in range(k) if typ[j]==2):
        return
    over=sum(typ[j]==0 and occupied[j-1] and occupied[j] for j in range(k))
    assert over<=q
    if i:
        assert over<=q-1 and q>=2
        pins+=1
    assert z+2*u+4*i-3*R+over-q<=0
    j=k-q-z
    assert u-2*R-j-2*q+4*i<=0
    boundary+=defect=="hidden" or defect=="pin"
    high+=1

defects=("none","empty","hidden","pin","arm","mark","step")
for k in (3,4,5):
    for bare in combinations(range(k),2):
        for typ in product((1,2),repeat=k-2):
            if 2 not in typ:
                continue
            T=list(typ)
            C=tuple(0 if j in bare else T.pop(0) for j in range(k))
            for W in product(range(2),repeat=k):
                for d in defects:
                    high_ledger(C,W,d)
for k in range(6,17):
    for _ in range(1000):
        bare=rng.sample(range(k),2)
        nonstar=rng.choice([j for j in range(k) if j not in bare])
        C=tuple(0 if j in bare else 2 if j==nonstar else rng.randrange(1,3)
                for j in range(k))
        W=tuple(rng.randrange(2) for j in range(k))
        high_ledger(C,W,rng.choice(defects))
assert pins and boundary
print("one-defect high-ratio role checks",high,"sole-pin",pins,
      "hidden-or-pin endpoint",boundary)

# One globally missing arm always leaves one real arm on both shores.
arms=0
for q in range(1,15):
    for lost in range(-1,4*q):
        available=set(range(4*q))-{lost}
        assert all(any(x in available for x in (2*j,2*j+1)) for j in range(2*q))
        arms+=1
print("one-arm shore checks",arms)
print("all diagnostics passed")
