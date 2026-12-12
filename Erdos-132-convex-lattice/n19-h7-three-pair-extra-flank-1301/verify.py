"""Find full opposing junctions and an extra unit flank in batch 1293 labels."""
from collections import Counter
from hashlib import sha256
from itertools import permutations
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(u,v):
    return tuple(sorted((u,v)))

def instances(C,E,G,M):
    for p,b,q,f in permutations(range(7),4):
        if pair(p,q) not in G or pair(b,f) not in G:continue
        if pair(p,b) in G+M or pair(q,f) in G+M:continue
        if pair(b,q) in G or pair(p,f) in G:continue
        k=int(pair(b,q) in M)+int(pair(p,f) in M)
        for x in C[b]&C[p]:
            for y in C[q]&C[f]:
                if pair(x,y) in E:yield k,(p,b,q,f,x,y)

def extra(C,E,G,M,T):
    for p,b,q,f,x,y in T:
        for u,v in permutations(set(range(7))-{p,b,q,f},2):
            if pair(u,v) not in G or pair(u,q) not in M:continue
            low=[(p,u),(q,v),(p,v),(b,u),(f,u)]
            if any(pair(*a) in G+M for a in low):continue
            l,r=pair(p,q)
            if (l<b<r)==(l<u<r):continue
            for z in C[p]&C[u]:
                for w in C[q]:
                    if pair(z,w) not in E or len({x,y,z,w})!=4:continue
                    low=[(q,x),(p,y),(q,z),(u,y),(f,z),(u,x),(b,z),
                         (p,w),(b,w),(u,w),(f,w)]
                    if any(t in C[h] for h,t in low):continue
                    return p,b,q,f,u,v,x,y,z,w

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='a17cd90e5d26b5a6ac9d63d18c83ea11c2e3221c628b39ca075d3ddda208f047'
counts=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    lists,E,G,M=map(parse,(h[4:],e,g,m))
    C=tuple(map(set,lists))
    cases=list(instances(C,E,G,M))
    T=[t for k,t in cases if k==2]
    A=extra(C,E,G,M,T)
    assert bool(T)==bool(A)
    assert A or any(k==1 for k,t in cases)
    counts[12-int(h[0]),bool(A)]+=1
    if '--ledger' in sys.argv:print(ix,A)
    if not A and '--residual' in sys.argv:print(line)
print('smooth, input, full and excluded, left')
for s in [3,4]:
    a,b=counts[s,True],counts[s,False]
    print(s,a+b,a,b)
n=sum(v for (k,t),v in counts.items() if t)
print('total',sum(counts.values()),n,sum(counts.values())-n)
assert n==16 and sum(counts.values())==144
