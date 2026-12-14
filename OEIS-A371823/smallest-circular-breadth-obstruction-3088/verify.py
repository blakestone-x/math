#!/usr/bin/env python3
from itertools import permutations

def breadth(p, circular):
    n=len(p)
    return min((min(j-i,n-j+i) if circular else j-i)+abs(p[i]-p[j])
               for i in range(n) for j in range(i+1,n))

def score(p):
    # Enumerate selected sets of VALUES, independently at each linear cut.
    # The integer digit is the number of selected smaller VALUES.
    p=tuple(a-1 for a in p)
    out=set()
    for mask in range(1,1<<len(p)):
        digits=tuple((mask&((1<<v)-1)).bit_count() for v in p if mask&(1<<v))
        out.add(digits)
    return len(out)

p=(1,11,3,6,10,2,8,5,12,7,4,9)
assert breadth(p,True)==4
for n in range(2,8):
    assert not any(breadth((1,)+q,True)>=4 for q in permutations(range(2,n+1)))
print("No circular breadth-four parent at orders 2 through 7.")
all_rows=[]
for g in range(1,13):
    q=p[:g]+(13,)+p[g:]
    scores=[]
    for c in range(13):
        child=q[c:]+q[:c]
        s=score(child)
        scores.append(s)
        all_rows.append((s,breadth(child,True),breadth(child,False),g,c,child))
    print(g,*scores)
assert len({x[-1] for x in all_rows})==156
best=max(x[0] for x in all_rows)
winners=[x for x in all_rows if x[0]==best]
keep=max(x[0] for x in all_rows if x[1]>=4)
assert best==3457 and keep==3443 and len(winners)==1
assert winners[0]==(3457,3,4,10,9,(7,13,4,9,1,11,3,6,10,2,8,5,12))
print("Unique winner (gap,cut)=(10,9), score 3457, circular breadth 3, linear breadth 4.")
print("Best circular-preserving score: 3443.")
