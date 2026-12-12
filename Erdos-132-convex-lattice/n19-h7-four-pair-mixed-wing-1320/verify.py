"""Mixed marked wings in the thirteen remaining four-pair labels."""
from ast import literal_eval
from collections import Counter
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path
import sys

def pair(i,j):
    return tuple(sorted((i,j)))

def find(C,E,G,M):
    for order in permutations(range(7),6):
        b,p,u,f,q,d=order
        if not any(sorted(r:=tuple(s*(i-b)%7 for i in order))==list(r) for s in [1,-1]):continue
        H=set(order)
        if {v for v in G if H.issuperset(v)}!={pair(b,f),pair(p,q),pair(u,d)}:continue
        if {v for v in M if H.issuperset(v)}!={pair(b,q),pair(b,u),pair(f,d)}:continue
        for x,y,w in product(C[b]&C[p],C[q]&C[f],C[b]&C[d]):
            if len({x,y,w})!=3 or pair(x,y) not in E:continue
            if [{i for i in H if j in C[i]} for j in (x,y,w)]!=[{b,p},{q,f},{b,d}]:continue
            return (*order,x,y,w)

data=Path(sys.argv[1]).read_bytes()
assert sha256(data).hexdigest()=='ab452d753a637ca3bba826cbf95d56642955b734e2051a150e76a3e744991fc5'
counts=Counter()
for line in data.decode().splitlines():
    if ' | ' not in line:continue
    left,right=line.split(' | ')
    b,t,body=left.split(' ',2)
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    T=find(tuple(map(set,C)),E,G,M)
    assert bool(T)==(literal_eval(right)==(1,))
    counts[int(b),bool(T)]+=1
    if '--ledger' in sys.argv:print(line,T)
    if not T and '--residual' in sys.argv:print(line)
print('b, input, mixed wings, left')
for b in [8,9,10]:
    a,r=counts[b,True],counts[b,False]
    print(b,a+r,a,r)
n=sum(v for (b,t),v in counts.items() if t)
print('total',sum(counts.values()),n,sum(counts.values())-n)
assert sum(counts.values())==13 and n==10
