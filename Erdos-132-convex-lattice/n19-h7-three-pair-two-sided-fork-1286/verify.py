"""Two local gap witnesses on batch 1279 --residual rows."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(u,v):
    return tuple(sorted((u,v)))

def fork(C,E,G):
    for p,c in enumerate(C):
        partners=[sum(e)-p for e in G if p in e]
        for a,f in combinations(partners,2):
            for v in set(c)-C[a]-C[f]:
                both={sum(e)-v for e in E if v in e}
                left=(C[a]-C[f]-c)&both
                right=(C[f]-C[a]-c)&both
                if left and right:
                    return p,a,f,v,min(left),min(right)

def marked(C,E,G,M):
    for x,y in E:
        for z,w in ((x,y),(y,x)):
            for b,q in M:
                for b1,q1 in ((b,q),(q,b)):
                    if z not in C[b1] or w not in C[q1]:continue
                    for p,c in enumerate(C):
                        if z not in c or pair(p,q1) not in G:continue
                        for f,d in enumerate(C):
                            if w not in d or pair(b1,f) not in G:continue
                            if len({p,b1,q1,f})!=4:continue
                            if pair(b1,p) in G+M or pair(q1,f) in G+M:continue
                            if pair(p,f) in G:continue
                            return 1+int(pair(p,f) in M),(p,b1,q1,f,z,w)

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='a8e50f8572d2f063ef1277cbde20a13a7ca1a4539b8dd83ec956298777fcb105'
counts=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    lists,E,G,M=map(parse,(h[4:],e,g,m))
    C=tuple(map(set,lists))
    key=12-int(h[0]),len(set(sum(E,()))),len(E)
    J=fork(C,E,G)
    T=marked(C,E,G,M)
    assert T is not None
    tag=T[0] if J else 0
    counts[key,tag]+=1
    if '--ledger' in sys.argv:print(ix,J,T)
    if not tag and '--residual' in sys.argv:print(line)
print('(smooth, active, R edges): input, fork with one mark, fork with two, left')
for key in sorted({k for k,t in counts}):
    a,b,c=[counts[key,t] for t in (1,2,0)]
    print(key,a+b+c,a,b,c)
    if key[1]==9:assert not c
L=[sum(v for (k,t),v in counts.items() if t==j) for j in (1,2,0)]
print('total',sum(L),*L)
assert L==[64,14,368]
