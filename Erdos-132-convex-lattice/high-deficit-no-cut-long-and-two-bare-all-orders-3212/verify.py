#!/usr/bin/env python3
"""Exact scalar and signed ownership diagnostics for 3212."""
from fractions import Fraction as F
from itertools import product

D0=F(13,12)
assert F(407,288)**2<2
assert D0**2-1==F(25,144)<F(1,3)
assert 1+D0**2-1 < 2*(2-D0**2)
assert D0*(D0-1)<1
assert F(3,4)*F(551,576) > F(457,576)**2
assert F(2,3) > F(1,3)
assert F(13,12)<F(7,6)
assert F(25,12)*(F(3,2)-D0)>F(13,18)
assert F(5,12)>F(19,30)**2
assert F(3,4)**2 < F(2,3)-F(4,3)*(2-F(17,10))/4
assert F(19,20)**2 < (2+F(17,10))/4
assert F(2,3)/(F(19,20)+F(3,4))==F(20,51)<F(2,5)
assert F(24,13) < 4/(D0+1)
assert F(13,48) < F(3,10)  # sin(pi/10)=(sqrt(5)-1)/4 >3/10
assert F(11,5)**2<5
assert F(7,15)<F(1,2)
assert F(1,2)**2 < F(1,3)
print("Exact angular/lens scalars and both deficit/sum boundaries PASS")

states=[]
for j,b,u,i in product(range(4),range(2),range(2),range(2)):
    if j-1-b-u-i<1: continue
    z=3-j
    assert z+b+u+i<=1
    states.append((z,b,u,i))
assert sorted(states)==[(0,0,0,0),(0,0,0,1),(0,0,1,0),(0,1,0,0),(1,0,0,0)]
print("Actual units: no defect or exactly one empty, mark, hidden, pin")

# (gross assigned extra over the no-defect reference,
#  population difference, distinct forced savings)
rows={
 "both sums, no defect": (0,0,0),
 "either sum, empty": (1,-1,1),
 "either sum, missing leg": (2,0,1),
 "either sum, nonterminal missing switch": (1,0,0),
 "either sum, terminal missing switch": (2,0,1),
 "either sum, sole pin": (2,1,0),
 "high sum, terminal hidden": (3,1,1),
 "high sum, next-terminal hidden (one hit exchanged for overrun if needed)": (4,1,2),
 "high sum, central hidden (hit columns paid in baseline)": (2,1,0),
 "low sum, terminal hidden": (3,1,1),
 "low sum, next-terminal hidden (after owner/leaf repayment)": (3,1,2),
 "low sum, central hidden (after owner repayment)": (2,1,1),
}
for label,(gross,pop,savings) in rows.items():
    net=-1+gross-pop-savings
    assert net<=0,(label,net)
    print(label,net)

def mark(x,y):
    return tuple(sorted((x,y)))

checks=0
for L in range(7,65):
    good0=set(range(3,L-2))  # 3,...,L-3
    assert len(good0)==L-5>=2
    for h in range(1,L):
        # The original genuine cells are P_i P_{i+1}, with O--M inserted
        # between the two cells incident to h, not between vertices in a list.
        M=L+1
        cells=[(i,i+1) for i in range(L)]
        # Orient all original cells consistently from the even path row
        # to the odd row; M lies on the opposite row from its true pivot h.
        cells=[r if r[0]%2==0 else tuple(reversed(r)) for r in cells]
        cells.insert(h,(M,h) if h%2 else (h,M))
        seq=set()
        for r,s,t in zip(cells,cells[1:],cells[2:]):
            steps=[k for k in (0,1) if r[k]!=s[k]], [k for k in (0,1) if s[k]!=t[k]]
            assert all(len(x)==1 for x in steps)
            if steps[0]!=steps[1]:
                seq.add(mark(r[steps[0][0]],t[steps[1][0]]))
        shifted={k for k in (h-2,h-1) if 0<=k<=L-3}
        for k in range(L-2):
            assert (mark(k,k+3) in seq)==(k not in shifted)
        if h>=2: assert mark(h-2,M) in seq
        if h<=L-2: assert mark(M,h+2) in seq
        safe={k for k in good0 if not ({k-2,k-1}&shifted)}
        if h==1:
            assert 3 in safe
        elif h==L-1:
            assert L-3 in safe
        elif h==2:
            assert 4 in safe and 4!=h
        elif h==L-2:
            assert L-4 in safe and L-4!=h
        else:
            assert mark(h-3,h) in seq and mark(h-2,M) in seq  # genuine A-end window
            assert mark(h,h+3) in seq and mark(h+2,M) in seq  # reflected B-end
        checks+=1
print("Original two-row shifted switch and distinct intact-center diagnostics:",checks)
