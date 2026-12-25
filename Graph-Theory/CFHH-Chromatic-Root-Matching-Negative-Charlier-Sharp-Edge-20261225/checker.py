from fractions import Fraction as F
from math import comb
def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c
def scale(a,s):return [x*s for x in a]
def lin(a,x):return add([0]+a,scale(a,x))
def val(a,x):return sum(c*x**j for j,c in enumerate(a))
checks=0
for a in [F(1,10),F(1),F(3,2),F(7)]:
    fall=[[F(1)]]
    for n in range(1,51): fall.append(lin(fall[-1],-(n-1)))
    rec0=[F(1)];rec1=[a,F(1)]
    for n in range(1,51):
        p=[F(0)]
        for j in range(n+1):p=add(p,scale(fall[j],comb(n,j)*a**(n-j)))
        assert p==rec1,(a,n)
        rec0,rec1=rec1,add(lin(rec1,a-n),scale(rec0,a*n))
        checks+=1
print("Exact coefficient identity / three-term recurrence:",checks,"cases passed")
# Check chromatic counting formula by actual colorings of K_{2n} minus matching
from itertools import product
checks=0
for n in range(1,5):
    for q in range(1,7):
        direct=0
        # all n pairs need pair-color sets mutually disjoint
        for col in product(range(q),repeat=2*n):
            seen=set();good=True
            for j in range(n):
                pair=set(col[2*j:2*j+2])
                if seen & pair:good=False;break
                seen.update(pair)
            direct+=good
        def falling(x,k):
            r=1
            for l in range(k):r*=x-l
            return r
        assert direct==sum(comb(n,k)*falling(q,2*n-k) for k in range(n+1))
        checks+=1
print("Brute-force chromatic identity:",checks,"cases passed")
