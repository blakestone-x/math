"""All inner sites strict: sterile center at fifteen spokes. Python 3.10+."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-sterile-sixteen-spokes-1250'))
from verify import outerS,fmt,pq
from functools import lru_cache
from itertools import combinations_with_replacement
from itertools import combinations
from collections import Counter
def crosses(p,q):
 i,j=p;k,l=q
 return i<k<j<l or k<i<l<j
def classified(n):
    E=list(combinations(range(n),2))
    inds=[set(T) for T in combinations(range(n),n-3)]
    hist=Counter()
    def visit(G,rest,L):
        def works(T):
            return sum(sum(i in e and len(T&set(e))==1 for e in G)<=2 for i in range(n) if i not in T)>=2
        status=0 if not L else 1 if any(works(T) for T in L) else 2
        hist[status]+=1
        if status!=1:yield G,status
        for i,p in enumerate(rest):
            yield from visit(G+[p],[q for q in rest[i+1:] if set(p)&set(q) or crosses(p,q)],
                        [T for T in L if not set(p)<=T])
    out=list(visit([],E,inds))
    print(n,'graph counts [no independent set, qualified, failed qualification]:',hist[0],hist[1],hist[2])
    assert (hist[0],hist[1],hist[2]) == ((89,8119,0) if n==8 else (1252,27856,108))
    return out

def fails(n,E):
 V=set(range(n))
 choices=[]
 for T in map(set,combinations(V,n-4)):
  if any(set(e)<=T for e in E):continue
  if sum(sum(x in e and len(T&set(e))==1 for e in E)==1 for x in V-T)>=1:
   choices.append(T)
 for g in V:
  possible={v for v in V if all(v in (i,j) or ((i<v<j)!=(i<=g<j)) for i,j in E)}
  if not any(not possible&T for T in choices):yield g

O=outerS(5)
OS=[(set(G),set(sum((e for e in M if 6 not in e),())), {i:set(v if u==i else u for u,v in G if i in (u,v) and 6 not in (u,v)) for i in range(6)}) for G,M in O]
@lru_cache(None)
def possible(req,goods):
 req=set(req)
 allowed=[]
 for q,(G,M,N) in enumerate(OS):
  if not req<=G:continue
  if any(i in M for i,j in goods): continue
  if any(not N[i]<=set(j) for i,j in goods):continue
  allowed.append(q)
 return allowed
def sequences(n):
 for single in (range(6) if n==8 else [-1]):
  for t in range(4):
   for doubles in combinations(range(6),3+t):
    if single>=0 and single in doubles and (single-1)%6 in doubles:continue
    for skip in combinations_with_replacement(range(n-t),t):
     z=0; a=[]; slots=0; interior=set()
     for i in range(6):
      start=z
      if i!=single:
       z+=1+skip.count(slots);slots+=1
       interior.update(range(start+1,z))
      a.append((start,z))
      if i not in doubles:
       z+=1+skip.count(slots);slots+=1
     assert z==n and slots==n-t
     C=tuple((u%n,v%n) for u,v in a)
     assert len(set(sum(C,())))==n-t
     yield t,C,{i%n for i in interior}
def insertion(C,E,G,M,g):
    # B has nine labels here; g gives the location of U after B_g.
    for i,j in G+M:
        if j!=6:continue
        x,y=C[i]
        assert pq(x,y) not in E
        for a,b in E:
            if x in (a,b) and not (g-x)%9 < (a+b-2*x)%9:return False
            if y in (a,b) and (g-y)%9 < (a+b-2*y)%9:return False
    return True

def obstruction(C,E,G,M):
    # Return a bracketed center, its two flanks, the contact and its R-neighbor.
    for i in range(6):
        N=[u+v-i for u,v in M if i in (u,v)]
        if len(N)!=2 or 6 in N:continue
        a,b=sorted(N,key=lambda v:(v-i)%7)
        if not any((a-i)%7 < (u+v-2*i)%7 < (b-i)%7 for u,v in G if i in (u,v)):continue
        for x in C[i]:
            for p,q in E:
                if x in (p,q) and p+q-x not in C[a]+C[b]:
                    return i,a,b,x,p+q-x

def rows(n):
    Gs=[(E,gaps) for E,status in classified(n) if (gaps:=list(fails(n,E)))]
    result=Counter()
    passed=Counter()
    final=Counter()
    for t,C,interior in sequences(n):
        for E,gaps in Gs:
            V=set(sum(E,()))
            if interior&V:continue
            N=[{b if a==i else a for a,b in E if i in (a,b)} for i in range(n)]
            goods=tuple((i,tuple(j for j,v in enumerate(C) if c in v))
                        for i,(u,w) in enumerate(C) if u!=w for c in N[u]&N[w])
            assert len({i for i,j in goods})==len(goods)
            if len(goods)>=4:continue
            req=set()
            for side in (0,1):
                H={pair[side]:i for i,pair in enumerate(C) if pair[0]!=pair[1]}
                for u,v in E:
                    if u in H and v in H and v not in C[H[u]] and u not in C[H[v]]:
                        req.add(pq(H[u],H[v]))
            for row in possible(tuple(sorted(req)),goods):
                result[t,len(V)]+=1
                G,M=O[row]
                assert n==9
                left=[g for g in gaps if insertion(C,E,G,M,g)]
                if not left:continue
                passed[t,len(V)]+=1
                final[G,M]+=1
                bad=obstruction(C,E,G,M)
                assert bad is not None
                if '--ledger' in sys.argv:
                    print(t,fmt(C),'|',fmt(E),'|',fmt(G),'|',fmt(M),'|',left,'|',bad)
    print('nonsmooth labels, contact patterns, inner masks after swaps:',n,len(list(sequences(n))),len(Gs))
    print('aligned by (unsupported,active):',sum(result.values()),sorted(result.items()))
    print('after insertion:',sum(passed.values()),sorted(passed.items()))
    for (G,M),count in sorted(final.items()):
        print('outer mask',fmt(G),'|',fmt(M),'| rejected by angular flanks:',count)
    assert sum(result.values())==(0 if n==8 else 58296)
    assert sorted(final.values())==([] if n==8 else [71,71])
rows(8)
rows(9)
