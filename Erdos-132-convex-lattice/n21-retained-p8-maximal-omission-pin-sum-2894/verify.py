from fractions import Fraction as F
from math import factorial
from itertools import combinations

for u,i in ((1,4),(2,3)):
    B=13-u-i
    assert B==8
    assert [(e,J) for e in range(8) for J in range(8) if e+B+J>=22]==[(7,7)]
sites=set(range(1,7))
selected=[]
for omit in sites:
    S=sites-{omit}
    if not any(set(range(k,k+4))<=S for k in range(1,4)):selected.append(omit)
assert sorted(selected)==[3,4]
print("unselected original internal pivot before reversal:",sorted(selected))
for j in sites:
    l,r=j-1,6-j
    assert (l+1)//2+(r+1)//2==3
S=sites-{3};exc=[]
for A in combinations(sites,2):
    split=set(A)
    singles=S-split
    adjacent=any(j+1 in singles for j in singles)
    if 3 in split:
        j=next(iter(split-{3}))
        assert adjacent and any(abs(j-k)==1 for k in singles)
    elif adjacent:
        if not any(abs(j-k)==1 for j in split for k in singles):
            assert split=={1,2} and {3,4}<=sites and 4 in singles
    else:
        exc.append((A,tuple(sorted(singles))))
assert exc==[((1,5),(2,4,6)),((2,5),(1,4,6))]
print("two-split patterns without adjacent selected singletons:",exc)
a=F(11,49)
def c6(x):return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
assert c6(2*a)>F('.9008') and c6(3*a)>F('.7816')
assert 2*F('.9008')*(2*F('.7816')-1)>1
assert F(22,7)/22<F(1,6) and 1-F(1,6)**2/2>F('.98')
assert 2*F('.98')-1-1/(2*F('.98'))>0
print("both exact strict angular comparisons: pass")
