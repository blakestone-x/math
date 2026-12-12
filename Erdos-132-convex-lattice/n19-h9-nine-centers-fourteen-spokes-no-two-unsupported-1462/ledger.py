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

def prod(E,sites,N):
    adj=[set() for _ in range(19)]
    for i,k in E:adj[i].add(k);adj[k].add(i)
    dist=[]
    for i in H:
        d={i:0}
        queue=[i]
        for k in queue:
            for u in adj[k]-d.keys():
                d[u]=d[k]+1
                queue.append(u)
        dist.append(d)
    return any(dist[u].get(q,20)*dist[v].get(9+k,20)<=6
               for u in H for v in N[u] for k,T in enumerate(sites) if u in T
               for q in T-{u} if q not in N[v])


Y=range(9,17)
sides={pair(i,9+(i-8)%8) for i in Y}

def trial(G,N,X,sites,M,totals):
    neighbors=[(i,sum(1<<u for u in N[i]),sum(1<<j for j in Y if i in sites[j-9])) for i in H]
    low={i for i in X if tuple(sorted(N[i])) in M}
    options=[]
    for i in H:
        if low and len(N[i])==2 and i not in low:continue
        W=[j for j in Y if sites[j-9]<=N[i] and (i not in X or sites[j-9]==N[i])]
        if W:options.append((i,W))
    def rec(a,L,used):
        if len(L)+len(options)-a+len(M)<7:return
        if a<len(options):
            i,W=options[a]
            rec(a+1,L,used)
            for j in W:
                if j not in used:rec(a+1,L+[(i,j)],used|{j})
            return
        double={j for i,j in L if i in X}
        lost={(u,v) for u,v in sides if u in double and v in double and sites[u-9]&sites[v-9]}
        for r in range(13-len(M)-len(L),7):
            for R in combinations(sorted(sides-lost),r):
                E=list(M)+L+list(R)
                totals['trials']+=1
                if not paths(E,8,neighbors):continue
                totals['paths']+=1
                assert len(G)==9 and G=={pair(i,(i+4)%9) for i in H}
                assert prod(E,sites,N)
                if '--ledger' in sys.argv:print('product',show(G),M,sites,L,R)
    rec(0,[],set())

total=Counter()
for G,N in graphs((),edges):
    B={i for i in H if len(N[i])==2}
    hinges={e for e in J0 if len(N[e[0]])==1 and N[e[0]]==N[e[1]]}
    if len(hinges)==3:continue
    assert len(hinges)<=1
    totals=Counter()
    for gaps in combinations(sorted(J0),3):
        X={i for i in B if tuple(sorted(N[i])) not in gaps}
        if not X:continue
        totals['rows']+=1
        for ab in combinations_with_replacement(H,2):
            sites=[]
            for i in H:
                sites.extend([{i}]*ab.count(i))
                e=pair(i,(i+1)%9)
                if e not in gaps:sites.append(set(e))
            assert len(sites)==8
            if set.union(*sites)!=C:continue
            for M in subsets(hinges):
                totals['layouts']+=1
                trial(G,N,X,sites,M,totals)
    print(show(G),*[totals[key] for key in ('rows','layouts','trials','paths')])
    total+=totals
print('total',*[total[key] for key in ('rows','layouts','trials','paths')])
