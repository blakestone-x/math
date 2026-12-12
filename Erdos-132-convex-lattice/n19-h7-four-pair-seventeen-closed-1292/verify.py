"""Eliminate all batch 1284 seventeen-spoke rows. Run with assertions on."""
from ast import literal_eval
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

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

def marks(C,E,G,M):
    # Two radius-one circle centers at each end of the inner diameter.
    found={}
    for z,w in E:
        L=[i for i,t in enumerate(C) if z in t]
        T=[i for i,t in enumerate(C) if w in t]
        if len(L)!=2 or len(T)!=2 or set(L)&set(T):continue
        p,b=L
        for q,f in (T,T[::-1]):
            if pair(p,q) not in G or pair(b,f) not in G:continue
            if pair(p,b) in G+M or pair(q,f) in G+M:continue
            if pair(b,q) in G or pair(p,f) in G:continue
            i,j=pair(p,q)
            assert (i<b<j)!=(i<f<j)
            count=int(pair(p,f) in M)+int(pair(b,q) in M)
            found[count]=(p,b,q,f,z,w)
    return found


def test(C,E,G,M):
    W=find(tuple(map(set,C)),E,G,M)
    if W:return 'chain',W
    p,b,q,f,x,y=trap=marks(C,E,G,M)[2]
    H=[{sum(e)-i for e in G if i in e} for i in range(7)]
    T=[{sum(e)-i for e in G+M if i in e} for i in range(7)]
    eligible={pair(i,j) for i,j in combinations(range(7),2)
               if H[i]<=T[j] and H[j]<=T[i]}
    bases={pair(p,b),pair(q,f)}
    assert len(G)==len(E)==4 and len(set(sum(C,())))==9
    s,=[i for i,h in enumerate(H) if len(h)==2]
    a,k=sorted(H[s])
    assert k not in T[a]
    junction,=set(C[a])&set(C[k])
    assert eligible-bases=={(a,k)}
    gaps=[]
    for i in range(7):
        j=(i+1)%7
        u,v=C[i][1],C[j][0]
        if u==v:continue
        assert j not in T[i] and u not in C[j] and v not in C[i]
        gaps.append((i,j,u,v))
    assert len(gaps)==2
    return 'minimum',(trap,(s,a,k,junction),sorted(eligible),gaps)

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.startswith('(('))
print('input rows, digest:',len(data.splitlines()),sha256(data.encode()).hexdigest())
assert sha256(data.encode()).hexdigest()=='96e9ab6271d74d32a67c246db98fa8e40a4eb6a156ad64f024633d8da37da833'
counts=Counter()
for i,line in enumerate(data.splitlines(),1):
    args=literal_eval(line.replace(')) ((', ')), (('))
    tag,witness=test(*args)
    counts[tag]+=1
    if '--ledger' in sys.argv:print(i,tag,witness)
print('chain, minimum, left:',counts['chain'],counts['minimum'],len(data.splitlines())-sum(counts.values()))
assert counts==dict(chain=91,minimum=14)

