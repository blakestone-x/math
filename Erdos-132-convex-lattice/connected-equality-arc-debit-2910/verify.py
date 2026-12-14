"""Exact rational guards for the connected equality-boundary proof."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial

def cos6(x):
    return sum((-1)**k * x**(2*k) / factorial(2*k) for k in range(4))

for D,t,p,v in [(F("1.143"),F(".3555"),F(".5055"),F(6)),
                (F("1.194"),F(".4058"),F(".578"),F("4.898"))]:
    assert cos6(t)>(D+1)/(2*D) and cos6(p)>1/D
    assert v*t+2*p>F(22,7)
assert F("4.898")**2<24
assert F("1.194")**2<2
assert (4*F("1.143")-3)**2<3 and (3*F("1.194")-2)**2<3
assert (F(22,7))**2<10
print("original retained closing-angle scales: pass")

assert F(1,28)-5*F(1,25)/98-F(1,25)**2/196>0
assert (1+F(1,5))*F(1,5)/7<F(1,20)
C=F(21,20)
assert 4*C*F(".194")<1 and 6*C*F(".143")<1
assert F("6.9")**2<48 and F("1.4")**2<2 and F("9.7")**2>94
assert 7*C*F(5,42)<1
r=10
assert (r-F(1,5))**2-10-10*C*(r-2)==F(51,25)
assert 2*(r-F(1,5))+1-10*C>0
print("strict radial nonresonance at every required retained order: pass")

for i, G in [(1,3),(2,6),(3,10)]:
    all_edges=list(combinations(range(i),2))
    total=[]
    for mask in range(1<<len(all_edges)):
        h=[e for k,e in enumerate(all_edges) if mask>>k&1]
        cover=min(c.bit_count() for c in range(1<<i)
                  if all((c>>a&1) or (c>>b&1) for a,b in h))
        total.append(3*i+len(h)-cover)
    assert max(total)==G
assert all(3*i+i*(i-1)//2<=7+i-2 for i in range(3))
print("small true-pin contact caps and equality comparison: pass")
