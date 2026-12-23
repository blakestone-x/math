"""Exact counts from the border poset. The only binary blocks generated have length < n/2."""
from functools import cache
from collections import Counter
from math import comb

def profile(w):
    return tuple((b,w[:b].count('1')) for b in range(1,len(w)+1) if w[:b]==w[-b:])

def choose(m,k): return comb(m,k) if 0<=k<=m else 0

@cache
def alltypes(n):
    counts=Counter()
    containers=Counter()
    def insert(P,t):
        assert t>=0 and P not in counts
        if t:
            counts[P]=t
            for j in range(len(P)):containers[P[-1][1],P[:j]]+=t
    for a in range(1,(n-1)//2+1):
        over=Counter()
        for r in range(1<<a):
            w=(format(r,'0%db'%a)*((n+a-1)//a))[:n]
            P=profile(w)
            assert P[-2][0]>=n-a
            if P[-2][0]==n-a:over[P]+=1
        for P,t in over.items():insert(P,t)
    for b in range(n//2,0,-1):
        for B,mult in alltypes(b).items():
            base=2*B[-1][1]
            for k in range(base,base+n-2*b+1):
                insert(B+((n,k),),mult*choose(n-2*b,k-base)-containers[k,B])
    for k in range(n+1):insert(((n,k),),comb(n,k)-containers[k,()])
    assert sum(counts.values())==2**n
    for k in range(n+1):assert sum(t for P,t in counts.items() if P[-1][1]==k)==comb(n,k)
    return dict(sorted(counts.items()))


