"""Finite deterministic checks for the prime fluctuation argument.

Includes actual unfiltered occurrence maps and all deletion choices.
No asymptotic estimates or simulation.
"""
from collections import Counter,defaultdict
from itertools import combinations, permutations
from fractions import Fraction as Q
from math import comb, factorial as fac, prod
from functools import lru_cache
if not __debug__: raise RuntimeError("Use unoptimized Python")

def power_set(A):
    for j in range(len(A)+1):
        yield from map(frozenset,combinations(A,j))

def parts(V,g):
    rem=set(V)
    while rem:
        cur=set()
        stack=[rem.pop()]
        while stack:
            v=stack.pop()
            cur.add(v)
            for q in g[v]:
                if q in rem:
                    rem.remove(q)
                    stack.append(q)
        yield frozenset(cur)

def valuation(q,p):
    j=0
    while not q%p: q//=p;j+=1
    return j

def grouped(pi):
    groups=defaultdict(list)
    for S in power_set(range(len(pi))):
        s=sorted(S)
        key=tuple(sorted(range(len(s)),key=lambda i:pi[s[i]]))
        groups[key].append(S)
    return groups

def graph(pi,S,images):
    # Use actual map domains and a literal selected adjacency graph.
    O=(sorted(S),sorted(S,key=pi.__getitem__))
    nb={x:set() for x in S}
    for o in O:
        for x,y in zip(o,o[1:]):nb[x].add(y);nb[y].add(x)
    allmaps=[]
    dom={}; out={}
    for T in images:
        P=tuple((x,y) for x,y in zip(O[0],sorted(T)) if x!=y)
        allmaps.append(P)
        dom[P]=frozenset(x for x,y in P)
        out[P]=T-S
    V=frozenset(p for p in allmaps if p and len(list(parts(dom[p],nb)))==1)
    D=frozenset(p for p in V if len(dom[p])==len(out[p]))
    g={p:set() for p in V}
    for p,q in combinations(V,2):
        touch=any(x in dom[q] or nb[x]&dom[q] for x in dom[p])
        if out[p]&out[q]: assert touch
        if touch:g[p].add(q);g[q].add(p)

    @lru_cache(None)
    def indep(C):
        if not C:return 1
        p=next(iter(C))
        return indep(C-{p})+indep(C-{p}-g[p])
    assert indep(V)==len(images)
    assert indep(D)==sum(len(dom[p])==len(out[p]) for p in allmaps)
    @lru_cache(None)
    def shape(C):
        A=frozenset().union(*(dom[p] for p in C))
        Y=frozenset().union(*(out[p] for p in C))
        keys=(lambda x:x,pi.__getitem__)
        labels={z:tuple(sum(f(x)<f(z) for x in S-A) for f in keys) for z in A|Y}
        valid=(len({labels[x] for x in A})==len(A)
               and all(labels[x]==labels[y] for p in C for x,y in p)
               and sum(len({labels[x][i] for x in A}) for i in (0,1))==len(A)+1)
        return A,Y,valid

    return allmaps,dom,out,V,D,g,nb,indep,shape

def check(pi,stats,byrank=None):
    G={}
    for sig,images in grouped(pi).items():
        k=len(sig); n=len(pi)
        for S in images:
            data=graph(pi,S,images); G[S]=data
            allmaps,dom,out,V,D,g,nb,indep,shape=data
            stats['samples']+=1
            if byrank is not None:
                pos={x:i for i,x in enumerate(sorted(S))}
                for p in allmaps:
                    if len(dom[p])==len(out[p]):
                        byrank[sig,tuple(sorted(pos[x] for x in dom[p]))]+=1
            direct=list(parts(D,g))
            for C in direct:
                A,Y,ok=shape(C)
                if ok:
                    assert indep(C)<=2**len(Y)
                    if len(C)<=10:
                        for W in power_set(C):
                            if W and len(list(parts(W,g)))==1:
                                assert shape(W)[2]
                                stats['hereditary']+=1
            # All direct shortest paths have alternating pairwise non-touching vertices.
            for p in D:
                seen={p}; pending=[p]; path={p:(p,)}
                while pending:
                    x=pending.pop(0)
                    for z in (g[x]&D)-seen:
                        seen.add(z);pending.append(z)
                        path[z]=path[x]+(z,)
                        for parity in (0,1):
                            combined=tuple(sorted(pair for P in path[z][parity::2] for pair in P))
                            assert combined in dom
                        stats['alternating path tests']+=1
                        stats['max path length']=max(stats['max path length'],len(path[z]))
            # Every affected full component is covered by nondirect roots
            # together with the direct components meeting each root.
            lost=[C for C in parts(V,g) if C-D]
            cover=V-D
            for root in V-D:
                cover=cover.union(*(C for C in direct if C&g[root]))
            assert cover==frozenset().union(*lost)
            for prime in (2,3,5,7):
                assert abs(valuation(indep(V),prime)-valuation(indep(D),prime))<=2*len(cover)
            if cover:stats['nondirect samples']+=1

    # Every label, comparing the full and deleted graphs with their exact supports.
    for S,data in G.items():
        allmaps,dom,out,V,D,g,nb,indep,shape=data
        for z in range(len(pi)):
            other=G[S-{z}]
            maps2,dom2,out2,V2,D2,g2,nb2,indep2,shape2=other
            D2=frozenset(p for p in D2 if z not in out2[p])
            if z in S:
                U=frozenset(p for p in D if z not in dom[p] and not nb[z]&dom[p])
                T=frozenset(p for p in D2 if not nb[z]&dom2[p])
                stats['selected deletions']+=1
            else:
                U=frozenset(p for p in D if z not in out[p]);T=D2
                stats['omitted deletions']+=1
            assert U==T and all((g[p]&U)==(g2[p]&T) for p in U)
            for A,B,gr,gs,f,h in ((D,D2,g,g2,shape,shape2),(D2,D,g2,g,shape2,shape)):
                L2=list(parts(B,gs))
                for C in parts(A,gr):
                    if C<=U:
                        assert f(C)==h(C)
                        K=next(K for K in L2 if C<=K)
                        if K!=C:
                            assert K-U
                            stats['untouched components absorbed']+=1
                            if not f(C)[2]:
                                assert not h(K)[2]
                                stats['exceptional absorption']+=1
                    else:
                        stats['touched direct components']+=1

def runprod(A,O):
    r=0;q=1
    for x in tuple(O)+(None,):
        if x in A:r+=1
        else:q*=comb(2*r,r);r=0
    return q

def main():
    stats=Counter(); ntests=0
    for n in range(1,7):
        byrank=Counter()
        for pi in permutations(range(n)):check(pi,stats,byrank)
        for k in range(n+1):
            m=n-k
            for sig in permutations(range(k)):
                for A in power_set(range(k)):
                    a=len(A)
                    lhs=byrank[sig,tuple(sorted(A))]
                    if a<=m:
                        mp=fac(m)//fac(m-a)
                        den=(fac(k+a)//fac(k))**2
                        r=runprod(A,range(k))*runprod(A,sig)
                        assert Q(lhs*fac(k),fac(n)*comb(n,k))==Q(mp*r,den)
                    else:assert lhs==0
                    ntests+=1
    # Synthetic orders exercising a bridge between otherwise separate islands.
    check((0,1,2,4,3,5,6,7),stats)
    check((0,1,3,2,4,5,7,6,8),stats)
    assert stats['untouched components absorbed']>0 and stats['max path length']>=3
    print('direct support first moments, given selected order:',ntests)
    for k in sorted(stats):print(k,stats[k])

if __name__=='__main__':main()
