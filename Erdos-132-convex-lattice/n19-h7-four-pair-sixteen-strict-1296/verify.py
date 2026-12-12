"""Eliminate all batch 1291 four-mark rows. Run with assertions on."""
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


from fractions import Fraction as F
from math import isqrt

def bounds():
    def lower(q):
        return F(isqrt(q.numerator*10**16//q.denominator),10**8)
    def upper(q):
        return lower(q)+F(1,10**8)
    counts=Counter()
    for i in range(75):
        lo,hi=F(i,100),F(i+1,100)
        u=2*upper(1-lo/4)-1
        l=lower(1-hi/4)
        k=l/(1+l)
        t=k*(lower(1+lo-u*u/4)+lower(1-u*u/4))/2
        if 2*t>u:
            counts['gap']+=1
            continue
        perimeter=F(22,7)*upper(1+hi)
        assert 8*t>perimeter
        if hi<t*t:
            counts['both']+=1
            continue
        c=u/k-lo*k/u
        assert c>0
        h=lower(4-c*c)
        assert 6*t+h>perimeter
        counts['both and one']+=1
    print('parameter bins:',sorted(counts.items()))

def test(C,E,G,M):
    W=find(tuple(map(set,C)),E,G,M)
    if W:return 'chain',W
    p,b,q,f,x,y=trap=marks(C,E,G,M)[2]
    H=[{sum(e)-i for e in G if i in e} for i in range(7)]
    T=[{sum(e)-i for e in G+M if i in e} for i in range(7)]
    eligible={pair(i,j) for i,j in combinations(range(7),2)
               if H[i]<=T[j] and H[j]<=T[i]}
    bases={pair(p,b),pair(q,f)}
    shared=set()
    for i in range(7):
        j=(i+1)%7
        u,v=C[i][1],C[j][0]
        if u==v:
            shared.add(pair(i,j))
            assert len(set(C[i])|set(C[j]))>1
        else:
            assert j not in T[i] and u not in C[j] and v not in C[i]
    assert len(shared)==5 and sum(x==y for x,y in C)<=1
    occupied=[]
    vacant=[]
    for i in range(7):
        if len(H[i])==2:
            a,k=sorted(H[i])
            if set(C[a])&set(C[k]):
                assert (a,k) in shared and k not in T[a]
                occupied.append((i,a,k))
            else:
                vacant.append(i)
    assert occupied
    (r,s),=eligible-bases
    if len(G)==4:
        assert not vacant and len(occupied)==1
        assert occupied[0][1:]==(r,s) and bases<=shared
        return 'four',(trap,occupied)
    assert len(G)==5 and len(vacant)==1 and len(occupied)==2
    z=vacant[0]
    assert z not in (r,s) and (H[r]-H[s] or H[s]-H[r])
    return 'five',(trap,occupied,z,(r,s))

bounds()
data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.startswith(('4 8 0 (','4 9 0 (')))
print('input rows, digest:',len(data.splitlines()),sha256(data.encode()).hexdigest())
assert sha256(data.encode()).hexdigest()=='d52eee4f12ab33a42260edb176b108dd2828a2bcfde0d374eda3ee96192e1aba'
counts=Counter()
for i,line in enumerate(data.splitlines(),1):
    args=literal_eval(line[6:].replace(')) ((', ')), (('))
    tag,witness=test(*args)
    counts[tag]+=1
    if '--ledger' in sys.argv:print(i,tag,witness)
print('chain, four diameters, five diameters, left:',counts['chain'],counts['four'],counts['five'],len(data.splitlines())-sum(counts.values()))
assert counts==dict(chain=281,four=98,five=30)
