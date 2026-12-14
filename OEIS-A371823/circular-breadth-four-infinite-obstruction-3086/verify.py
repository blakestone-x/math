#!/usr/bin/env python3
from fractions import Fraction as F

def breadth(p, circular=False):
    n=len(p)
    return min((min(j-i,n-j+i) if circular else j-i)+abs(p[i]-p[j])
               for i in range(n) for j in range(i+1,n))

def marked(w):
    n=len(w)
    out=[set() for _ in range(n+1)]
    for s in range(1<<n):
        L=[(i,a) for i,a in enumerate(w) if s>>i&1]
        rank={a:j for j,a in enumerate(sorted(a for _,a in L))}
        pattern=tuple(rank[a] for _,a in L)
        for c in range(n+1):
            out[c].add((pattern,(s&((1<<c)-1)).bit_count()))
    return tuple(map(len,out))

p=(4,7,2,5,9,3,6,1,8)
assert breadth(p)==4
assert len(set(p))==len(p)==9
M=marked(p)
print("P",*M)
winners=[]
preserving=[]
for g in range(10):
    q=p[:g]+(10,)+p[g:]
    line=marked(q)
    print("Q"+str(g),*line)
    winners.extend((s,g,c) for c,s in enumerate(line))
    if breadth(q)>=4: preserving.extend(line)
assert max(M)==292
assert max(preserving)==581
assert sorted(winners,reverse=True)[0]==(590,3,5)
assert sum(s==590 for s,_,_ in winners)==1
assert max(s for s,g,c in winners if (g,c)!=(3,5))<590
assert breadth(p[:3]+(10,)+p[3:])==3
assert 590*(1-F(8*16,2**16))**4>584
print("Unique marked winner: score 590 at (3,5); preserving maximum 581; outside-slot cap 584.")
print("Exact padding margin at t=16: pass.")
