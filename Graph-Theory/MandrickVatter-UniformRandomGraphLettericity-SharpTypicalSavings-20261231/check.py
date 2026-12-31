from itertools import combinations,product,permutations
from random import Random
from fractions import Fraction as F

def constraints(t):
    pairs=list(zip(t[::2],t[1::2]))
    def e(a,b):return tuple(sorted((a,b)))
    return [(e(u,c),e(u,d)) for i,(a,b) in enumerate(pairs) for c,d in pairs[i+1:] for u in (a,b)]

def rank(C):
    p={}
    def f(x):
        if x not in p:p[x]=x
        if p[x]!=x:p[x]=f(p[x])
        return p[x]
    r=0
    for a,b in C:
        x,y=f(a),f(b)
        if x!=y:p[x]=y;r+=1
    return r

rng=Random(20261231)
ntest=0
for k in range(1,10):
    t=tuple(range(2*k))
    C=constraints(t)
    assert rank(C)==k*(k-1)
    for s in range(2*k+1):
        for rep in range(100):
            W=set(rng.sample(t,s))
            v=list(W)+list(range(2*k,4*k-s));rng.shuffle(v)
            Cp=constraints(v)
            rt=sum(set(a+b)<=W for a,b in C)
            ct=sum(a in W and b in W for a,b in zip(t[::2],t[1::2]))
            assert rt<=ct*(s-ct-1) or ct==0
            defect=2*k*(k-1)-rank(C+Cp)
            assert defect<=rt and 4*rt<=s*s
            ntest+=1
# Literal decoder check: all G(6,1/2) adjacency bit assignments on nested word.
k=3;t=tuple(range(2*k));C=constraints(t)
order=t[::2]+t[1::2][::-1]
label={v:v//2 for v in t}
edges=list(combinations(t,2))
valid=0
for bits in product([0,1],repeat=len(edges)):
    E=dict(zip(edges,bits))
    ok=all(E[a]==E[b] for a,b in C)
    decoder={}; consistent=True
    for i,u in enumerate(order):
        for v in order[i+1:]:
            key=(label[u],label[v]);b=E[tuple(sorted((u,v)))]
            if key in decoder and decoder[key]!=b:consistent=False;break
            decoder[key]=b
        if not consistent:break
    assert ok==consistent
    valid+=ok
assert valid==2**(k*k)
print(f'PASS {ntest} exact constraint-rank overlap comparisons, k=1..9')
print(f'PASS all 32768 six-vertex graphs against literal nested decoder: {valid} successes')
