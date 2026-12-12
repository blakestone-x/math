"""Minimum assignments with one unsupported site, eight centers and six junctions."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import sys
from functools import lru_cache

H=range(9)
C=set(range(8))
T=8
Y=range(9,18)
sides={(9,17)}|{(v,v+1) for v in range(9,17)}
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

def packed(G):
    for k,limit in ((3,3),(4,7)):
        for edges in combinations(G,k):
            ends={v for edge in edges for v in edge}
            if len(ends)==2*k and sum(a in ends and b in ends for a,b in G)<=limit:return True
    return False

@lru_cache(None)
def layout(gaps,abc):
    entries=[]
    for i in sorted(C):
        for _ in range(abc.count(i)):entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij not in gaps:entries.append(set(ij))
    if set().union(*entries)!=C:return None,None
    S=dict(zip(Y,entries))
    assert len(S)==9
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==2
    for a,b in cuts:
        gg,=[g for g in gaps if set(g)<=S[a]|S[b]]
        touch[(a,b)]=set(gg)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1+abc.count(i) for i in C)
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

def paths(E,d,neighbors):
    # Distances in number of edges must be >=d for D, >=d-1 for spokes.
    g=[0]*19
    for a,b in E:
        g[a]|=1<<b
        g[b]|=1<<a
    for i,dia,unit in neighbors:
        seen=layer=1<<i
        for t in range(1,d):
            out=0
            while layer:
                bit=layer&-layer
                out|=g[bit.bit_length()-1]
                layer-=bit
            layer=out&~seen
            if not layer:break
            if layer&dia or (t<d-1 and layer&unit):return False
            seen|=layer
    return True


def run():
    totals=Counter()
    vacant=Counter()
    for G,N in graphs((),pairs):
        flanks={tuple(sorted(n&C)) for n in N if len(n&C)==2}
        if len(flanks)<=2:
            assert packed(G)
            vacant['graphs']+=1
            for gaps in combinations(sorted(J0-flanks),2-len(flanks)):
                full=C-{x for uv in flanks|set(gaps) for x in uv}
                assert len(full)>=4 and all(N[i] and all(N[v]&C=={i} for v in N[i]) for i in full)
                vacant['gap choices']+=1
        A={i for i in H if N[i]}
        B={i for i in H if len(N[i]&C)==2}
        if not B:continue
        active=T in A
        flag='active' if active else 'inactive'
        def inc(tag):totals[flag,tag]+=1
        inc('graphs')
        small=packed(G)
        assert not G&J0
        flank={i:tuple(sorted(N[i]&C)) for i in B}
        assert set(flank.values())<=J0 and len(set(flank.values()))==len(B)
        hinges={e for e in pairs if e[1]-e[0] in (1,8)
                and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
        for g in combinations(sorted(J0),2):
            X={i for i in B if flank[i] not in g}
            if not X:continue
            inc('gaps')
            for abc in combinations_with_replacement(sorted(C),3):
                S,on=layout(g,abc)
                if S is None:continue
                for M in subsets(hinges):
                    inc('layouts')
                    bound=17 if active else 14
                    low={i for i in X if flank[i] in M}
                    options=[]
                    for i in sorted(A):
                        if i in B and low and i not in low:continue
                        targets=[j for j in Y if S[j]<=N[i]
                                 and (i not in X or S[j]==N[i]&C)]
                        if targets:options.append((i,targets))
                    for L in mixed(options,bound-len(M)-9,{}):
                        ordinary=set(L)&B
                        charge=set()
                        for i in C:
                            loose=N[i]-B
                            turning=i in X and N[i]&ordinary
                            if i not in abc and (loose or turning):charge.add(i)
                            if abc.count(i)==1 and i in X and (len(loose)>=2 or
                                                loose&C and N[i]&ordinary&C):charge.add(i)
                        for R in subsets(sides,bound-len(M)-len(L)):
                            inc('trials')
                            loss=sides-set(R)
                            if any(not on[i]&loss for i in charge):continue
                            inc('span')
                            if any(len(N[i])==2 and flank[i] in M and
                                   all(u not in g[0]+g[1] and u not in abc and not on[u]&loss for u in N[i])
                                   for i in ordinary&X):continue
                            inc('ends')
                            assert small
                            neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in Y if i in S[j])) for i in H]
                            E=list(M)+list(L.items())+list(R)
                            d=8 if low else 7
                            inc('d'+str(d))
                            if not paths(E,d,neighbors):continue
                            inc('paths'+str(d))
                            assert not active and len(E)==14 and loss
                            if '--ledger' in sys.argv:
                                print(show(G),show(g),abc,show(M),sorted(L.items()),R,d)
                            for u in sorted(A-X-set(L)):
                                for a,b in sorted(loss):
                                    inc('extensions'+str(d))
                                    graph=E+[(T,u),(T,a),(T,b)]
                                    assert not paths(graph,d,neighbors)
    print('vacant',sorted(vacant.items()))
    for flag in ('active','inactive'):
        print(flag,sorted((k,v) for (f,k),v in totals.items() if f==flag))
if __name__=='__main__':run()
