#!/usr/bin/env python3
"""2996: exact split angular gates and five-pivot selection roles."""
from fractions import Fraction as Q
from itertools import combinations

D0=Q(1073,1000)
psi,tau=Q(3709,10000),Q(2615,10000)
def cl(a): return 1-a*a/2+a**4/24-a**6/720
def sl(a): return a-a**3/6
assert Q(6363,1000)**2*2<81
assert cl(psi)>1/D0 and cl(tau)>(D0+1)/(2*D0)
assert 4*psi+Q(6363,1000)*tau>Q(22,7)
a=Q(19,50)
assert 8*Q(16,15)**2*sl(a/2)*sl(a/4)*(1-(3*a/4)**2/2)>D0**2-1
assert D0*a<Q(41,100)
assert Q(97,100)**2<1-Q(41,100)**2/4
assert D0**2-1 < Q(1,13)**2+2*Q(97,100)/13
assert cl(Q(355,1000))>Q(15,16) and cl(Q(1,4))>Q(31,32)
assert 4*Q(355,1000)+7*Q(1,4)>Q(22,7)
assert Q(7,5)**2<2
assert (Q(3,2)**2+1)/(Q(3,2)**2-1)**2<4
assert 4*Q(3,2)+Q(3,2)/(Q(3,2)**2-1)>7
print("11001 split and 11011 inner two-split angle contradictions: exact")

def canon(z): return min(z,tuple(6-j for j in z[::-1]))
actual=set()
for b in (2,3,4,5):
    for selected in combinations(range(1,6),b):
        if any(set(range(k,k+4))<=set(selected) for k in (1,2)):
            continue
        adjacent=sum(y-x==1 for x,y in zip(selected,selected[1:]))
        for u in range(b-1):
            for L in range(b-1-u):
                if u+L<adjacent:
                    continue
                vacancy=4+u+L-b
                assert vacancy in (1,2)
                actual.add((canon(selected),u+L,vacancy))
expect={
 ((1,3),0,2),((1,4),0,2),((1,5),0,2),((2,4),0,2),
 ((1,2,4),1,2),((1,2,5),1,2),((1,3,4),1,2),
 ((1,3,5),0,1),((1,3,5),1,2),((1,2,3,5),2,2),((1,2,4,5),2,2)}
assert actual==expect
for row in sorted(actual): print(row)
