from itertools import combinations, product
from math import factorial
def subsets(xs):
    for mask in range(1<<len(xs)):
        yield tuple(x for j,x in enumerate(xs) if mask>>j&1)
def label(d,C,R,a,c,s):
    B1=2*d*C+1; B2=d*C*C+1; B3=2*d*C*C+1
    return a+c+B1*a*c+B1*B2*(a*a+c*c)+B1*B2*B3*(R*a*c*(a+c)+(1<<s))
# All labelled graphs through n=5. Greedy proper primary coloring with 5 distinct odd primes;
# local secondary color greedy per pair (at most 2d-1 colors), but actual pair coloring
# compiled by recursive search with b=d, so independently exact for each tested graph.
primes=[101,103,107,109,113]
graphs=orientations=checks=0
for n in range(2,6):
    allE=list(combinations(range(n),2))
    for mask in range(1,1<<len(allE)):
        edges=[e for i,e in enumerate(allE) if mask>>i&1]
        N=[set() for _ in range(n)]
        for u,v in edges:N[u].add(v);N[v].add(u)
        d=max(map(len,N)); primary=[]
        for u in range(n):
            used={primary[v] for v in N[u] if v<u}
            primary.append(next(p for p in primes if p not in used))
        b=max(sum(primary[v]==p for v in N[u]) for u in range(n) for p in primes)
        R=1<<b; C=max(primary)
        groups={}
        for idx,(u,v) in enumerate(edges):groups.setdefault(tuple(sorted((primary[u],primary[v]))),[]).append(idx)
        secondary=[-1]*len(edges)
        for ids in groups.values():
            def go(i,used):
                if i==len(ids):return True
                idx=ids[i];u,v=edges[idx]
                for s in range(b):
                    if (u,s) not in used and (v,s) not in used:
                        secondary[idx]=s
                        if go(i+1,used|{(u,s),(v,s)}):return True
                return False
            assert go(0,set())
        weights=[label(d,C,R,primary[u],primary[v],secondary[i]) for i,(u,v) in enumerate(edges)]
        for o in range(1<<len(edges)):
            sums=[0]*n
            for i,(u,v) in enumerate(edges):sums[u if o>>i&1 else v]+=weights[i]
            for u,v in edges:
                assert sums[u]!=sums[v],(n,edges,primary,secondary,o,u,v)
                checks+=1
            orientations+=1
        graphs+=1
# Independent local data: edge orientation into either side, arbitrary neighbor prime lists
# (with multiplicity<=b), match-bit distinct at each endpoint and common bit fixed.
local=0
for d in (1,2,3):
    for b in range(1,d+1):
        R=1<<b; colors=primes[:3]; C=max(colors)
        for a,c in combinations(colors,2):
            for edge_bit in range(b):
                def options(x,y,common):
                    # matching bit set excludes edge bit if common edge absent.
                    output=[]
                    for m in range(d+1):
                        for nbr in product([p for p in colors if p!=x],repeat=m):
                            if any(nbr.count(p)>b for p in colors):continue
                            for bs in product(range(b),repeat=m):
                                match=[s for p,s in zip(nbr,bs) if p==y]
                                if len(set(match))!=len(match):continue
                                if ((edge_bit in match)!=common):continue
                                # if included, matching bit denotes common edge
                                output.append(sum(label(d,C,R,x,p,s) for p,s in zip(nbr,bs)))
                    return set(output)
                for direction in (True,False):
                    U=options(a,c,direction);V=options(c,a,not direction)
                    assert not(U&V),(d,b,a,c,edge_bit,direction,U&V)
                    local+=len(U)*len(V)
print(dict(graphs=graphs,orientations=orientations,edge_checks=checks,abstract_distinct_sum_comparisons=local))
