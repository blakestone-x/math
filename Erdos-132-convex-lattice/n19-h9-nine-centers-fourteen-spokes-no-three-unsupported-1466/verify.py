"""A necessary subgraph of the minimum pairs, with metric path cutoffs."""
import sys
from collections import Counter
from itertools import combinations, combinations_with_replacement

H=range(9)
C=set(H)
J0={(0,8)}|{(i,i+1) for i in range(8)}
edges=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(sorted(G)<=sorted(pair((i*t+p)%9,(j*t+p)%9) for i,j in G) for p in H for t in (-1,1)):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len(N[i])>=2 or len(N[j])>=2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def subsets(xs):
    for k in range(len(xs)+1):yield from combinations(sorted(xs),k)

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


def arm(G,M,J):
    for s in (1,-1):
        for B in H:
            P=(B+s)%9
            for F in H:
                Q=(F+s)%9
                if not {pair(B,P),pair(F,Q)}<=J:continue
                for A in H:
                    seq=(B,P,A,F,Q)
                    d=[s*(i-B)%9 for i in seq]
                    if len(set(d))!=5 or d!=sorted(d):continue
                    hull=set(combinations(sorted(seq),2))
                    if hull&G!={pair(B,F),pair(B,A),pair(P,Q)}:continue
                    if hull&M!={pair(B,Q),pair(P,F)}:continue
                    for name,i in [('armQ',Q),('armP',P)]:
                        j=(i+s)%9
                        if j not in seq and pair(i,j) in J:
                            yield name,word(B,P,F,Q,A),word(i,j)

three={'030415162728':'020514172638','040516263738':'030615273648'}
Y=range(9,16)
sides={pair(i,9+(i-8)%7) for i in Y}
total=Counter()
for G,N in graphs((),edges):
    B={i for i in H if len(N[i])==2}
    hinges={e for e in J0 if len(N[e[0]])==1 and N[e[0]]==N[e[1]]}
    stats=Counter()
    for gaps in combinations(sorted(J0),2):
        if len(set.union(*map(set,gaps)))<4:continue
        J=[(i,(i+1)%9) for i in H if pair(i,(i+1)%9) not in gaps]
        if show(G) in three:
            w=three[show(G)]
            marks=set(zip(map(int,w[::2]),map(int,w[1::2])))
            hit=min(arm(G,marks,J0-set(gaps)),key=lambda h:0 if h[0]=='armQ' else 1)
            stats[hit[0]]+=1
            if '--ledger' in sys.argv:print(show(G),show(gaps),w,*hit)
            continue
        X={i for i in B if tuple(sorted(N[i])) not in gaps}
        if not X:continue
        stats['rows']+=1
        sites=list(map(set,J))
        neighbors=[(i,sum(1<<u for u in N[i]),sum(1<<j for j in Y if i in sites[j-9])) for i in H]
        touch={}
        for j in Y:
            v=J[j-9][1];touch[v]=pair(j,9+(j-8)%7)
            if (v,(v+1)%9) not in J:touch[(v+1)%9]=touch[v]
        assert set(touch)==C
        for M in subsets(hinges):
            low={i for i in X if tuple(sorted(N[i])) in M}
            for L0 in subsets(low or X):
                L=[(i,9+sites.index(N[i])) for i in L0]
                lost={touch[i] for i in H if N[i]-B or (i in X and N[i]&set(L0)) or
                                           (len(N[i])==2 and N[i]<=set(L0))}
                for R in subsets(sides-lost):
                    E=list(M)+L+list(R)
                    if len(E)<8:continue
                    stats['trials']+=1
                    if not paths(E,8,neighbors):continue
                    assert L and len(E) in (8,9)
                    stats[len(E)]+=1
                    if '--ledger' in sys.argv:print(show(G),show(gaps),M,L,R)
                    for n in range(7):
                        (a,b),_,(c,d)=J[n],J[(n+1)%7],J[(n+2)%7]
                        assert len({a,b,c,d})==4
                        if d not in N[a]:stats['short']+=1
                        elif d not in N[b] and N[b]-N[a]:stats['left']+=1
                        elif a not in N[c] and N[c]-N[d]:stats['right']+=1
                        else:
                            assert d in N[b] and a in N[c]
                            stats['both']+=1
    keys=['armQ','armP','rows','trials',8,9,'short','left','right','both']
    print(show(G),*[stats[k] for k in keys])
    total+=stats
print('total',*[total[k] for k in keys])
