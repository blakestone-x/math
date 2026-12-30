from itertools import combinations
import random

def matching_families(vertices):
    if not vertices:
        yield [];return
    v,*rest=vertices
    yield from matching_families(rest)
    for i,u in enumerate(rest):
        for tail in matching_families(rest[:i]+rest[i+1:]):
            yield [(v,u)]+tail

def edges_conflict(edges):
    return [(i,j) for i,j in combinations(range(len(edges)),2) if set(edges[i])&set(edges[j])]

def masks(m,hardneg):
    adj=[0]*m
    for i,j in hardneg:adj[i]|=1<<j;adj[j]|=1<<i
    def rec(i,selected):
        if i==m:yield selected;return
        yield from rec(i+1,selected)
        if not(selected&adj[i]): yield from rec(i+1,selected|(1<<i))
    return rec(0,0)

def opt(m,neg,pos):
    clauses=[(1<<i)|(1<<j) for i,j in pos]
    return max((M.bit_count() for M in masks(m,neg) if all(M&c for c in clauses)),default=-1)

def transform(N,H,cycle):
    # Order of edges: initial 3, separator 3, original 3, ...; final separator if cycle.
    s=N+int(cycle); m=3+3*N+3*s
    orig=[3+6*i+3+j for i in range(N) for j in range(3)]
    mid=[4+6*i for i in range(s)]
    P=[(orig[i],orig[j]) for i,j in H]+[(0,2),(1,mid[0])]
    P += [(mid[i]+1,mid[i+1]) for i in range(s-1)]
    assert len(set(x for e in P for x in e))==2*len(P)
    Nega=[(i,i+1) for i in range(m-1)]
    if cycle:Nega.append((m-1,0))
    return m,Nega,P,s+2

tot=0
for N in (1,2):
    oldneg=[(3*i,3*i+1) for i in range(N)]+[(3*i+1,3*i+2) for i in range(N)]
    for H in matching_families(list(range(3*N))):
        base=opt(3*N,oldneg,H)
        for cyc in (False,True):
            m,neg,pos,offset=transform(N,H,cyc)
            got=opt(m,neg,pos)
            assert got==(-1 if base<0 else base+offset)
            tot+=1
print('Exhaustive small forcing matching/path-cycle optimum transfers:',tot)

def maxpair(n,adj):
    from functools import lru_cache
    @lru_cache(None)
    def go(left):
        if not left:return ()
        a=(left&-left).bit_length()-1; rem=left^(1<<a)
        best=go(rem)
        for b in range(a+1,n):
            if rem>>b&1 and adj[a]>>b&1:
                now=((a,b),)+go(rem^(1<<b))
                if len(now)>len(best):best=now
        return best
    return go((1<<n)-1)

ng=nm=0
for n in range(1,6):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        ed=[e for i,e in enumerate(E) if mask>>i&1];m=len(ed)
        neg=edges_conflict(ed);adj=[0]*m
        for u,v in neg:adj[u]|=1<<v;adj[v]|=1<<u
        J=maxpair(m,adj);used={x for e in J for x in e}
        pos=[(1<<a)|(1<<b) for a,b in J]+[1<<i for i in range(m) if i not in used]
        # Connected components, odd edge count.
        unseen=set(range(n));o=0
        while unseen:
            v=unseen.pop();q=[v];seen={v}
            for u in q:
                for a,b in ed:
                    w=b if a==u else a if b==u else None
                    if w is not None and w in unseen:unseen.remove(w);seen.add(w);q.append(w)
            o+=sum(a in seen for a,b in ed)%2
        assert m-2*len(J)==o
        for M in masks(m,neg):
            assert sum(bool(M&p) for p in pos)==M.bit_count()
            nm+=1
        ng+=1
print('All labeled simple G n<=5:',ng)
print('Matching soft-count identities:',nm)
print('All exact checks passed.')

