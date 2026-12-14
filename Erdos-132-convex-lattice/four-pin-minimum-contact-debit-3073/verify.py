from fractions import Fraction as F
from itertools import combinations

m=F(3,25); D=F(11,10); x=F(56,125)
lo=F(1732,1000); hi=F(1733,1000)
assert lo*lo<3<hi*hi and m*m+lo*m>D*D-1
assert (2+hi)*m<x and D+x<lo
# 52° > pi/4+1/10; bound 2sin(pi/4+1/10) by rational Taylor.
t=F(1,10)
assert F(7,5)*(1-t*t/2+t-t**3/6)>1+x
# 112° > pi/2+3/10; bound cos(112°) above by -sin(3/10).
t=F(3,10)
assert -t+t**3/6 < -F(1,10)
assert 1/(2*D)-x-x*x/2 > -F(1,10)
print("3073: exact common-lift angular guards")

pairs=list(combinations(range(4),2))
for mask in range(1<<6):
    E=[e for j,e in enumerate(pairs) if mask>>j&1]
    if len(E)==6: continue
    covers=[S for r in range(5) for S in combinations(range(4),r)
            if all(u in S or v in S for u,v in E)]
    tau=min(map(len,covers))
    if len(E)<=4:
        assert len(E)+12-tau<=14
    else:
        assert tau==2
        C=[S for S in covers if len(S)==2]
        assert len(C)==1
        A=set(range(4))-set(C[0])
        assert tuple(sorted(A)) not in E
print("3073: four-pin graph debit; only opposite-apex K4-minus-edge exception")
