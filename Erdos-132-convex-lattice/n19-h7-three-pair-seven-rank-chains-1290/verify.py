"""Find the full trapezoid plus attached fork on batch 1286 --residual rows."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(u,v):
    return tuple(sorted((u,v)))

def find(C,E,G,M):
    for b in range(7):
        N=[sum(e)-b for e in G if b in e]
        for f in N:
            for a in set(N)-{f}:
                if pair(f,a) in G+M:continue
                for p,q in G:
                    for i,j in ((p,q),(q,p)):
                        if len({a,b,i,j,f})<5:continue
                        if pair(i,f) not in M or pair(b,j) not in M:continue
                        if any(v in G+M for v in [pair(b,i),pair(f,j),pair(a,j)]):continue
                        # P and A on same side of BF
                        lo,hi=pair(b,f)
                        if (lo<i<hi)!=(lo<a<hi):continue
                        for x in C[b]&C[i]:
                            for y in C[f]&C[j]:
                                if pair(x,y) not in E or y in C[a]:continue
                                for v in C[a]&C[f]:
                                    if len({v,x,y})==3:
                                        return i,b,j,f,a,x,y,v

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='925b098c2bd8e8b617a989e79903ab8bd6bc48d51b62bd8091986d81b8902cd5'
counts=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    lists,E,G,M=map(parse,(h[4:],e,g,m))
    C=tuple(map(set,lists))
    key=12-int(h[0]),len(E)
    assert len(set(sum(E,())))==8
    U=find(C,E,G,M)
    counts[key,bool(U)]+=1
    if '--ledger' in sys.argv:print(ix,U)
    if not U and '--residual' in sys.argv:print(line)
print('(smooth, R edges): input, excluded, left')
for key in sorted(set(k for k,t in counts)):
    a,b=counts[key,True],counts[key,False]
    print(key,a+b,a,b)
    if key[1]==5:assert not b
n=sum(v for (k,t),v in counts.items() if t)
print('total',sum(counts.values()),n,sum(counts.values())-n)
assert n==112 and sum(counts.values())==368
