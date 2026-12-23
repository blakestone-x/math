
from itertools import combinations,permutations
from collections import Counter
from functools import lru_cache
E=list(combinations(range(6),3)); M=len(E); FULL=(1<<M)-1
index={e:i for i,e in enumerate(E)}
H=3418
Hedges=[e for i,e in enumerate(E) if H>>i&1]
assert Hedges==[(0,1,3),(0,1,5),(0,2,3),(0,2,5),(0,3,5),(1,2,3),(1,2,4)]
# Vertex 4 is in exactly one edge.
assert sum(4 in e for e in Hedges)==1
perms=[tuple(index[tuple(sorted(p[v] for v in e))] for e in E) for p in permutations(range(6))]
def image(mask,p):
    result=0
    while mask:
        b=mask&-mask; mask-=b;result|=1<<p[b.bit_length()-1]
    return result
copies={image(H,p) for p in perms}
rules={}
for C in copies:
    x=C
    while x:
        b=x&-x;x-=b
        rules[C^b]=rules.get(C^b,0)|b
@lru_cache(None)
def close(S):
    while True:
        T=S
        for A,b in rules.items():
            if S&A==A:T|=b
        if T==S:return S
        S=T
@lru_cache(None)
def canon(S):
    return min(image(S,p) for p in perms)
def cr(S):return canon(close(S))
witness=None
for X in combinations(range(M),7):
    S=sum(1<<i for i in X)
    if close(S)==FULL:witness=S;break
assert witness is not None and witness.bit_count()==7
print('H',H,'copies',len(copies),'rules',len(rules),'seven witness',witness,[E[i] for i in range(M) if witness>>i&1])
# Rank inequality certificate: cap S,b and sub S,b,c.
# Positive integer multipliers represent six times the LP dual certificate.
cert=[
(13,'cap',0,1,0),
(6,'sub',0,1,2),
(1,'sub',0,1,524288),
(1,'sub',1,2,524288),
(5,'cap',3,65536,0),
(1,'sub',7,16,262144),
(1,'cap',7,64,0),
(1,'sub',23,32,8192),
(1,'sub',28,1,262144),
(1,'cap',28,65536,0),
(1,'cap',54,1,0),
(1,'sub',54,1024,4096),
(1,'sub',1044,512,65536),
(3,'cap',1044,65536,0),
(3,'cap',1044,262144,0),
(1,'sub',1063,65536,524288),
(1,'sub',1066,128,8192),
(1,'cap',1066,4096,0),
(1,'sub',1078,8192,262144),
(2,'cap',1188,1,0),
(3,'cap',1189,2,0),
(1,'sub',1189,8192,262144),
(2,'cap',1192,1,0),
(1,'cap',1193,65536,0),
(1,'cap',1537,2,0),
(1,'cap',1539,2048,0),
(1,'sub',1572,8,4096),
(1,'cap',1580,262144,0),
(3,'sub',3221,256,512)
]
lhs=Counter();rhs=0
for mult,kind,S,b,c in cert:
    assert b and b&(b-1)==0 and S&b==0
    if kind=='cap':
        classes=(cr(S|b),cr(S));lhs[classes[0]]+=mult;lhs[classes[1]]-=mult;rhs+=mult
    else:
        assert c and c&(c-1)==0 and (S|b)&c==0
        classes=tuple(cr(X) for X in [S,S|b|c,S|b,S|c])
        for X,sign in zip(classes,[1,1,-1,-1]):lhs[X]+=mult*sign
    print(mult,kind,S,b,c,'classes',*classes)
lhs.pop(cr(0),None);lhs={S:a for S,a in lhs.items() if a}
print('Rank certificate',lhs,rhs)
assert lhs=={FULL:6} and rhs==39
# Stabilized closure of six-edge seeds: fix the six vertices of
# the first witness, and regard all other vertices as anonymous.
# For n>=12 every template is realizable using distinct outside vertices.
types=[x for j in range(4) for x in combinations(range(6),j)]
idx={x:i for i,x in enumerate(types)}; OFULL=(1<<len(types))-1
orules={}; a=[-1]*6; templates=0
def rec(i,used):
    global templates
    if i==6:
        templates+=1
        L=[1<<idx[tuple(sorted(a[v] for v in e if a[v]>=0))] for e in Hedges]
        counts=Counter(L); C=0
        for b in L:C|=b
        for b,v in counts.items():
            if v==1:orules[C^b]=orules.get(C^b,0)|b
        return
    a[i]=-1;rec(i+1,used)
    for j in range(6):
        if not (used>>j&1):a[i]=j;rec(i+1,used|(1<<j))
rec(0,0)
assert len(types)==42 and len(orules)==26272
print('Orbit types',len(types),'embedding templates',templates,'antecedents',len(orules))
def oclose(S):
    while True:
        T=S
        for A,b in orules.items():
            if S&A==A:T|=b
        if T==S:return S
        S=T
Hbits=sum(1<<idx[e] for e in Hedges)
for e in Hedges:
    seed=Hbits^(1<<idx[e]); C=oclose(seed)
    assert C!=OFULL and C.bit_count()==9
    print('Remove',e,'closure types:',[types[i] for i in range(len(types)) if C>>i&1])
print('FULL EXACT ASYMPTOTIC COUNTEREXAMPLE PASS')
