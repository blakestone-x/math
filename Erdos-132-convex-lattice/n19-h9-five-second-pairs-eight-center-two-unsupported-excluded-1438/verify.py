"""Minimum assignments with two unsupported sites, eight centers and seven junctions."""
from collections import Counter
from itertools import combinations
import sys

H=range(9)
C=set(range(8))
T=8
Y=range(9,17)
sides={(9,16)}|{(v,v+1) for v in range(9,16)}
J0={(0,7)}|{(i,i+1) for i in range(7)}
pairs=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E)) or '-'

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def subsets(pool,start=0):
    for n in range(max(start,0),len(pool)+1):
        yield from combinations(sorted(pool),n)

def inactive_bound(G):
    for k,limit in ((3,3),(4,7)):
        for edges in combinations(G,k):
            ends={v for edge in edges for v in edge}
            if len(ends)==2*k and sum(a in ends and b in ends for a,b in G)<=limit:return True
    return False

def layout(gap,P):
    entries=[]
    for i in sorted(C):
        if i==P:entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij!=gap:entries.append(set(ij))
    S=dict(zip(Y,entries))
    assert len(S)==8 and set().union(*entries)==C
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==1
    (a,b),=cuts
    assert set(gap)<=S[a]|S[b]
    touch[cuts[0]]=set(gap)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1+(i==P) for i in C)
    return S,on

def mixed(options,need,L):
    if len(L)+len(options)<need:return
    if not options:
        yield L
        return
    i,targets=options[0]
    yield from mixed(options[1:],need,L)
    for j in targets:
        if j not in L.values():yield from mixed(options[1:],need,{**L,i:j})

def run():
    totals=Counter()
    for G,N in graphs((),pairs):
        A={i for i in H if N[i]}
        B={i for i in H if len(N[i]&C)==2}
        if not B:continue
        active=T in A
        flag='active' if active else 'inactive'
        def inc(tag):totals[flag,tag]+=1
        inc('graphs')
        if not active:assert inactive_bound(G)
        assert not G&J0
        flank={i:tuple(sorted(N[i]&C)) for i in B}
        assert set(flank.values())<=J0 and len(set(flank.values()))==len(B)
        hinges={e for e in pairs if e[1]-e[0] in (1,8)
                and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
        for g in sorted(J0):
            X={i for i in B if flank[i]!=g}
            if not X:continue
            inc('gaps')
            for P in sorted(C):
                S,on=layout(g,P)
                for M in subsets(hinges):
                    inc('layouts')
                    bound=13 if active else 10
                    low={i for i in X if flank[i] in M}
                    options=[]
                    for i in sorted(A):
                        if i in B and low and i not in low:continue
                        targets=[j for j in Y if S[j]<=N[i]
                                 and (i not in X or S[j]==N[i]&C)]
                        if targets:options.append((i,targets))
                    for L in mixed(options,bound-len(M)-8,{}):
                        ordinary=set(L)&B
                        charge=set()
                        for i in C:
                            loose=N[i]-B
                            turning=i in X and N[i]&ordinary
                            if i!=P and (loose or turning):charge.add(i)
                            if i==P and i in X and (len(loose)>=2 or
                                                loose&C and N[i]&ordinary&C):charge.add(i)
                        for R in subsets(sides,bound-len(M)-len(L)):
                            inc('trials')
                            loss=sides-set(R)
                            if any(not on[i]&loss for i in charge):continue
                            inc('span')
                            if any(len(N[i])==2 and flank[i] in M and
                                   all(u not in g and u!=P and not on[u]&loss for u in N[i])
                                   for i in ordinary&X):continue
                            inc('ends')
                            assert not active and len(M)+len(L)+len(R)==10
                            assert loss
                            for U in sorted(A-X-set(L)):
                                for F in sorted(loss):
                                    inc('extensions')
                                    if not any(S[j]<=N[U] for j in F):continue
                                    assert any(S[j]=={P} and P in N[U] for j in F)
                                    inc('middle')
                                    if all(P in S[j] for j in F):continue
                                    inc('short flank')
                                    assert P in ordinary&X
                                    V,=[i for i,j in L.items() if S[j]=={P}]
                                    assert V!=U and N[P]=={U,V}
                                    used=(ordinary|{U})&B
                                    edge=next(e for e in sorted(G) if set(e)<=used)
                                    u,v=edge
                                    assert len(N[u])==len(N[v])==2 and not N[u]&N[v]
                                    if '--ledger' in sys.argv:
                                        print(show(G),show([g]),P,show(M),sorted(L.items()),R,U,F,V,edge)
    for flag in ('active','inactive'):
        print(flag,sorted((k,v) for (f,k),v in totals.items() if f==flag))

if __name__=='__main__':run()
