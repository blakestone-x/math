"""Independent incidence and occupancy screen. No numerical realizability claim."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
def counts(r):
    for i in range(3):
        b=10-i
        for o,s in product(range(3),range(r-1)):
            if o+s>5:continue
            for e in range(5,min(r,8)):
                if e+b+s+o<20:continue
                for v in range(10-r):
                  for eps in range(10-r-v):
                    for F in range(s,min(9,b-o)+1):
                      upper=eps+F+b+3*i-20
                      for k in range(1,min(upper,b)+1):
                        for L in range(max(0,2*s-2*k-2*(b-F)),3+2*v):
                          yield (r,i,o,s,e,v,eps,F,k,L)
def screen(row):
    r,i,o,s,e,v,eps,F,k,L=row
    T=range(2,r)
    for leaves in combinations_with_replacement(T,9-r):
        interior=set(leaves)-{2,r-1}
        if len(interior)!=v:continue
        for seams in combinations(T,s):
          S=set(seams)
          for ords in combinations([(r if r%2 else r-1,2),(r-1 if r%2 else r,1)],o):
            stats['words']+=1
            if o==2 and e>r-3 and S&{2,3,r-2,r-1}:
                stats['ordinary']+=1;continue
            centers=set().union(*ords,*[{x-1,x+1} for x in S])
            if len(centers)>7:
                stats['centers']+=1;continue
            if any(set(range(j,j+4))<=S for j in T):
                stats['four']+=1;continue
            slots=[(2,3),(r-1,r-2)]+[(u,h) for u in interior for h in (u-1,u+1)]
            if sum(h in S for u,h in slots)<L:
                stats['slots']+=1;continue
            assert r in (7,8) and o==1 and e==r-1 and L==len(slots) and e+o==r
            assert 2*s==2*k+2*(10-i-F)+L and {3,r-2}<=S
            if any(leaves.count(q)==1 and not set(leaves)&{q-1,q+1} for q in interior):
                stats['bisection']+=1; continue
            if r==8:
                assert leaves[0] in (2,r-1)
                stats['alternation']+=1;continue
            if not interior:
                stats['terminal_geometry']+=1;continue
            assert interior=={4} and leaves==(4,4)
            if {2,6}&S:
                stats['term_equal']+=1;continue
            by_pivot=Counter(h for u,h in slots)
            assert S=={3,4,5} and sum(by_pivot[x]<2 for x in S)<=1
            stats['ordinary_neighbor']+=1
stats=Counter()
ledger=[]
for r in (7,8,9):
    for row in counts(r):
        ledger.append(row);screen(row)
print("coarse profiles",len(ledger),sorted(Counter((r,e,o) for r,i,o,s,e,v,eps,F,k,L in ledger).items()))
print(sorted(stats.items()))
assert len(ledger)==14 and 2*stats['words']==sum(stats.values())
from fractions import Fraction as Q
import math
def sinlo(x):
    return sum((-1)**k*x**(2*k+1)/math.factorial(2*k+1) for k in range(6))
def coslo(x):
    return sum((-1)**k*x**(2*k)/math.factorial(2*k) for k in range(6))
pi=Q(314159,100000)
ph=Q(31416,10000)
d=Q(587,500); m=Q(981,5000); rt=Q(173205,100000)
assert rt**2<3 and d**2-1<m*m+rt*m
assert d+2*m<2*sinlo(pi*52/180)
assert 3*d*m+4*m*m<1
assert d+3*m<2*sinlo(pi*62/180)
assert (d+5*m/2)**2<3*(1-m*m/4)
assert (1-6*d*m-9*m*m)/(2*d)>-sinlo(pi*19/180)
assert 1+6*(1-1/d)/rt<2*sinlo(pi*50/180)
assert 1-rt/2<sinlo(pi/18)
assert (1+m)/2<sinlo(Q(65,100))
assert rt-1-ph/6>Q(208,1000)
assert sinlo(m+Q(208,1000))-m>Q(1,8)
assert m*m<4*Q(969,1000)*sinlo(Q(63,100)-ph/6)**2
assert coslo(Q(63,100))>Q(4,5)
assert Q(4,5)*Q(1645,2000)+rt/4>1
print('independent mixed and shared-mate margins pass')
