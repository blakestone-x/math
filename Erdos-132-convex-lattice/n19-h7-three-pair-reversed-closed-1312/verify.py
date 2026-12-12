"""Extract reversed wings on the exact 32 residual labels of batch 1307."""
from collections import Counter
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(i,j):
    return tuple(sorted((i,j)))

def find(C,E,G,M):
    for order in permutations(range(7),6):
        p,u,f,q,v,b=order
        if not any(sorted(r:=tuple(s*(i-p)%7 for i in order))==list(r)
                   for s in [1,-1]):continue
        H=set(order)
        if {e for e in G if H.issuperset(e)}!={pair(p,q),pair(b,f),pair(u,v)}:continue
        if {e for e in M if H.issuperset(e)}!={pair(b,q),pair(p,v)}:continue
        supports=[{p,b},{q,f},{p,u},{q,v}]
        for x,y,z,w in product(*(set.intersection(*(C[i] for i in T)) for T in supports)):
            if len({x,y,z,w})!=4:continue
            if {e for e in E if {x,y,z,w}.issuperset(e)}!={pair(x,y),pair(z,w)}:continue
            if [{i for i in H if a in C[i]} for a in (x,y,z,w)]!=supports:continue
            return p,b,q,f,u,v,x,y,z,w

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='a0c62ca666fb582ffd6f9d39adf1e9db92944971741b2d5cb05746d78ef624e2'
counts=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    lists,E,G,M=map(parse,(h[4:],e,g,m))
    A=find(tuple(map(set,lists)),E,G,M)
    counts[12-int(h[0]),bool(A)]+=1
    if '--ledger' in sys.argv:print(ix,A)
print('smooth, input, with reversed wings and excluded, left')
for s in [3,4]:
    a,b=counts[s,True],counts[s,False]
    print(s,a+b,a,b)
n=sum(v for (k,t),v in counts.items() if t)
print('total',sum(counts.values()),n,sum(counts.values())-n)
assert n==sum(counts.values())==32
