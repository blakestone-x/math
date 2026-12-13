"""Independent trace-cost and rational inequality checks for the archived bend.
Run with python3 -IB. No archived code imported.
"""
from fractions import Fraction as F
from itertools import product
# For any smooth w, endpoint difference and centered integral are
# pairings of w' with 1 and d/2-z. Reconstruct their inverse Gram law.
for d in map(F,[F(1,6),F(1,3),F(2,3),1,F(3,2),5]):
    G11=d
    G12=d*d/2-d*d/2
    G22=(d/2)**2*d - d*d*d/2+d**3/3
    assert G12==0 and 1/G22==12/d**3
    for a,b in product(range(-3,4),repeat=2):
        # primitive difference for arbitrary rigid trace a+b z
        U=a; V=a+b*d; mu=a*d+b*d*d/2
        assert mu-d*(U+V)/2==0
assert 4*F(9,16)**2*(F(81,2)+108)==F(24057,128)
assert F(24057,128)**2<3*109**2
print("straight inverse Gram and rigid residuals; stated Q <= 109(r-1)")
cases=0
for r in range(2,121):
  for t in range(5):
    # Each cell cut is at 0 or 3. Its vanishing tips are X_{k-1},X_{k+1};
    # edit +1 on left and -1 on right in units 9/16. At decorated positions,
    # a face adjacent to a former arc consumes a turn unit.
    line=farc=darc=0
    for j in range(r):
        cuts=({3} if j else set())|({0} if j+1<r else set())
        new={k for a,k in [(0,2),(0,4),(r-1,5),(r-1,1)][:t] if j==a}
        edits={(c+e)%6:(1 if c==3 else -1) for c in cuts for e in (-1,1)}
        assert len(edits)==2*len(cuts)
        assert not (set(edits)&(cuts|new))
        line+=sum(x*x for x in edits.values())
        for b in range(6):
            a=(b-1)%6
            if a in cuts or b in cuts:continue
            k=2-int(a in new)-int(b in new)
            assert k in [1,2]
            loss=(edits.get(b,0)-edits.get(a,0))**2
            if k==1:darc+=loss
            else:farc+=loss
    assert (line,farc,darc)==(4*(r-1),8*(r-2)+4-t,t)
    upper=F(9,16)**2*(line*F(81,2)+farc*F(27,7)+54*darc)
    assert upper**2<3*(70*(r-1))**2
    if r>=3:assert F(r*(r*r-1)*(r*r-4),80)>=F(r**5,162)
    cases+=1
print(cases,"bend costs in three arc classes; stronger check Q < 70(r-1)")
