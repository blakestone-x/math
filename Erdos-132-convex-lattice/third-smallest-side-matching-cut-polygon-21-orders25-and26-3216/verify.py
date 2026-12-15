#!/usr/bin/env python3
"""Exact ordinal, rational and residual-inventory checks for 3216."""
from fractions import Fraction as F
from itertools import product

mD, ellm = F(37,200), F(100,97)
assert mD*(ellm**2+ellm/2) < F(1,3)
assert mD*(ellm**2+ellm) < F(2,5)
assert 2*F(2,5)**2 < 1
assert 2*ellm*mD < F(1,2)  # a,b < 1/2, using D<2
assert 2 - 4*F(1,3)**2 > 0 and (2-4*F(1,3)**2)**2 > 2
assert mD*ellm/2 < F(1,6)
lo, hi = F(157,50)/32, F(22,7)/32
assert F(37,388) < lo-hi**3/6 < F(1,3)
assert F(6,5) < F(9,5) and F(6,5) < 2
assert 2*(1-(F(22,7)/16)**2/2) > ellm
print("Exact strip, exit, and angular inequalities: PASS")


def short(x,y):
    if (y-x)%21 == 11:
        x,y = y,x
    assert (y-x)%21 == 10
    return {(x+j)%21 for j in range(1,10)}


orientations = [0,0,0]
for K,a,b in product((10,11),range(1,10),range(1,10)):
    second = (a+1,K+b+1)
    if not 0 < second[0] < K < second[1] < 21 or second[1]-second[0] not in (10,11):
        continue
    H = short(0,K)&short(*second)
    if b == a+1:
        assert K==10 and H==set(range(1,a+1))
        orientations[0] += 1
    elif a == b+1:
        assert K==11 and H==set(range(12,12+b))
        orientations[1] += 1
    else:
        assert a==b
        if K==10:
            assert H==set(range(a+2,10))
            bases = [(x,x+1) for x in H if x+1 in H]
            if a==1:
                assert 10-(a+1)==8
                assert all(a+1<=x<y<=10 for x,y in bases)
            else:
                assert (a+9)-(a+1)==10-2==8
                assert all(2<=x<y<=10 and a+1<=x<y<=a+9 for x,y in bases)
        orientations[2] += 1
print("Cut-span orientations checked (positive, negative, balanced):", *orientations)

for x in range(1,9):
    for y in range(x+1,9):
        assert x<=7 and y>=2
print("Sole-cut distinct vacancy-side choices cover both short exits: PASS")


def compositions(n,k,base=0):
    if k==1:
        if n>=base:
            yield (n,)
    else:
        for first in range(base,n-base*(k-1)+1):
            for tail in compositions(n-first,k-1,base):
                yield (first,)+tail


# Only q>=2 needs an interior occupied component. Runs are placed
# in physical order with occupied edges (0,1),...,(q-1,q).
res=set()
masks=0
for h,q in [(3,2),(4,2),(4,3)]:
    v_in=set(range(q+1,h))
    o_in=set(range(1,q))
    for u in range(h-1):
        for rs in compositions(21-2*q-u,h,2):
            if max(rs)<8:
                continue
            beta=sum(r>2 for r in rs)
            if beta+u>h-1:
                continue
            for us in compositions(u,h):
                if any(r==2 and w for r,w in zip(rs,us)):
                    continue
                choices=[]
                for r,w in zip(rs,us):
                    if r==3:  # true star; omitted mates all on its larger shore
                        choices.append([1,2+w])
                    else:
                        choices.append(sorted({p+x for p in (r//2,(r+1)//2)
                                               for x in range(w+1)}))
                for short_counts in product(*choices):
                    if sum(short_counts)!=10-q:
                        continue
                    if any(short_counts[k]<2 for k in v_in):
                        continue
                    if any(short_counts[k]<2 or short_counts[k]*2!=rs[k]+us[k] for k in o_in):
                        continue
                    # In this range the true occupied-internal shape is a
                    # balanced path with no hidden mates. Its two end
                    # switches are distinct except in P4.
                    assert all(us[k]==0 for k in o_in), (h,q,rs,us,short_counts)
                    needed=sum(1 if rs[k]==4 else 2 for k in o_in)
                    if beta+u+needed>h-1:
                        continue
                    for k,R in enumerate(rs):
                        if R>=8:
                            masks+=1
                            assert k in v_in
                            res.add((h,q,R,tuple(sorted(rs)),u,beta,needed,short_counts[k]))
assert res=={(4,2,9,(2,2,4,9),0,2,1,4)}
print("Residual occupied-block populations:",sorted(res),"placements:",masks)

# Literal index-span comparisons in the final P9 geometry.
U,X,P1,P3,P5,P7,Y,V = range(3,11)
def rank(x,y):
    assert any(x<=a<b<=y for a,b in [(X,P1),(P7,Y)])
    return y-x+2
assert [rank(U,x) for x in [P1,P3,P5]] == [rank(X,x) for x in [P3,P5,P7]] == [4,5,6]
assert rank(X,P7)==6
assert rank(U,P7)==rank(X,Y)==7
assert (7-(-5))//2 == 6 and (11-(-3))//2 == 7
assert F(7,16)<F(1,2) and F(5,32)<F(1,2)
print("Final P9 short-arrow ranks 4,5,6; rank-seven chords have circle steps 6 and 7.")
