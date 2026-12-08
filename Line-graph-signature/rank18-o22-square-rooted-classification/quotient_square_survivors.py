#!/usr/bin/env python3
"""Independent whole-graph isotype quotient for the fixed rooted square survivors."""
import argparse
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from time import monotonic

N = 22
RMAX = 2742
CANDIDATE_CAP = 15_000_000
SECONDS = 35
START = monotonic()
root_calls = transforms = 0

PAIRS = tuple(combinations(range(6), 2))
POSITIONS = {e: i for i,e in enumerate(PAIRS)}
P6 = tuple(permutations(range(6)))
ROWMAPS = tuple(tuple(sum(1<<p[i] for i in range(6) if v>>i&1)
                      for v in range(64)) for p in P6)
ARM_PERMS = tuple(tuple(2*((start+step*i)%4)+(j^flips[i])
                        for i in range(4) for j in range(2))
                  for start,step in product(range(4),(-1,1))
                  for flips in product(range(2),repeat=4))
assert len(set(ARM_PERMS))==128

def bound():
    if monotonic()-START>=SECONDS:
        raise RuntimeError("isotype audit timeout; incomplete")

def rooted_cycles(G, length):
    """Enumerate every undirected simple cycle literally by minimum root."""
    def dfs(r, trail, used):
        end=trail[-1]
        if len(trail)==length:
            if r in G[end] and trail[1]<end:
                yield tuple(trail)
            return
        for v in G[end]:
            if v>r and v not in used:
                yield from dfs(r,trail+[v],used|{v})
    for v in range(N):
        yield from dfs(v,[v],{v})

@lru_cache(None)
def min_arm(edges):
    best=None
    achievers=[]
    for p in ARM_PERMS:
        im=tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in edges))
        if best is None or im<best:
            best,achievers=im,[p]
        elif im==best:
            achievers.append(p)
    return best,tuple(achievers)

@lru_cache(None)
def min_extra(edges):
    best=1<<15
    maps=[]
    for i,p in enumerate(P6):
        im=sum(1<<POSITIONS[tuple(sorted((p[a],p[b])))] for a,b in edges)
        if im<best:
            best,maps=im,[ROWMAPS[i]]
        elif im==best:
            maps.append(ROWMAPS[i])
    return best,tuple(maps)

def root_key(G,Q):
    global root_calls,transforms
    root_calls+=1
    assert root_calls<=5*RMAX
    root=set(Q)
    ps=[next(iter(G[u]-root)) for u in Q]
    assert len(set(ps))==4
    aa=[w for p in ps for w in sorted(G[p]-root)]
    assert len(aa)==len(set(aa))==8
    xx=sorted(set(range(N))-root-set(ps)-set(aa))
    assert len(xx)==6
    as_edges=tuple((i,j) for i,j in combinations(range(8),2) if aa[j] in G[aa[i]])
    xs_edges=tuple((i,j) for i,j in PAIRS if xx[j] in G[xx[i]])
    assert len(as_edges)+1==len(xs_edges)
    ar,aa_maps=min_arm(as_edges)
    xr,xx_maps=min_extra(xs_edges)
    rows=tuple(sum(1<<j for j,w in enumerate(xx) if w in G[u]) for u in aa)
    out=None
    transforms+=len(aa_maps)*len(xx_maps)
    assert transforms<=CANDIDATE_CAP
    for p in aa_maps:
        R=[0]*8
        for i in range(8):
            R[p[i]]=rows[i]
        for t in xx_maps:
            new=tuple(t[r] for r in R)
            if out is None or new<out:
                out=new
    return ar,xr,out

def independent_cut_audit(G):
    """Direct edge-removal audit on dispersed survivor representatives."""
    es=tuple((u,v) for u,A in enumerate(G) for v in sorted(A) if u<v)
    neighbor=[[(v,es.index((min(u,v),max(u,v)))) for v in G[u]] for u in range(N)]
    for k in (1,2,3):
        for excluded in combinations(range(len(es)),k):
            stack=[0]
            seen={0}
            while stack:
                v=stack.pop()
                for w,i in neighbor[v]:
                    if w not in seen and i not in excluded:
                        seen.add(w)
                        stack.append(w)
            assert len(seen)==N or k==3 and len(seen) in (1,N-1)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("rooted_dump")
    args=p.parse_args()
    groups={}
    all_input_roots=set()
    root_audits=0
    cut_audits=0
    hist=Counter()
    with open(args.rooted_dump, encoding="utf-8") as f:
        for row in f:
            if not row.startswith("seed "):
                continue
            i=root_audits
            assert i<RMAX and int(row.split()[1])==i
            if i%32==0:
                bound()
            edges=[tuple(map(int,t.split("-"))) for t in row.split(":")[1].split()]
            assert len(edges)==len(set(edges))==33 and all(0<=u<v<N for u,v in edges)
            g=[set() for _ in range(N)]
            for u,v in edges:
                g[u].add(v)
                g[v].add(u)
            assert all(len(r)==3 for r in g)
            assert not list(rooted_cycles(g,3))
            S=list(rooted_cycles(g,4))
            assert 1<=len(S)<=5
            assert sum(1 for q in S if set(q)==set(range(4)))==1
            assert len(S)==int(row.split()[7])
            checks=[set(q) for q in S]
            assert all(not a&b for a,b in combinations(checks,2))
            assert all(not q&set(c) for L in (5,6) for c in rooted_cycles(g,L) for q in checks)
            if i%613==0:
                independent_cut_audit(g)
                cut_audits+=1
            K=[root_key(g,q) for q in S]
            home_index=next(j for j,q in enumerate(S) if set(q)==set(range(4)))
            home=K[home_index]
            assert home not in all_input_roots
            all_input_roots.add(home)
            canonical=min(K)
            if canonical not in groups:
                groups[canonical]=(set(K),set(),tuple(edges),len(S),i)
            wanted,arrived,_,s0,_=groups[canonical]
            assert wanted==set(K) and s0==len(S) and home in wanted and home not in arrived
            arrived.add(home)
            root_audits+=1
    assert root_audits==RMAX and len(groups)==2504
    assert cut_audits==5 and root_calls==3431 and transforms==991888
    for j,(wanted,arrived,edges,ns,source) in enumerate(groups.values()):
        assert wanted==arrived
        hist[ns]+=1
        print("type",j,"source-root",source,"squares",ns,"root-orbits",len(wanted),":",
              *(f"{u}-{v}" for u,v in edges))
    print("rooted audits",root_audits,"unrooted isotypes",len(groups),"cut sample audits",cut_audits,
          "root choices",root_calls,"canonical matrix relabelings",transforms)
    assert hist=={1:2217,2:241,3:36,4:4,5:6}
    print("square counts by unrooted isotype",*sorted(hist.items()))
    bound()

if __name__=="__main__":
    main()
