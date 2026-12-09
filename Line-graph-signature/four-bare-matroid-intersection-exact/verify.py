#!/usr/bin/env python3
"""Bounded exact cross-check of near-total subdivisions: cubic orders 4, 6, 8."""
from itertools import combinations, permutations
from collections import Counter

def labeled_representatives(n):
    # Every cubic graph has a labeling with these three neighbors of 0.
    es=[(0,1),(0,2),(0,3)]
    rem=[0,2,2,2]+[3]*(n-4)
    def step():
        v=next((i for i,x in enumerate(rem) if x),None)
        if v is None:
            yield tuple(es)
            return
        d=rem[v]
        js=[i for i in range(v+1,n) if rem[i]]
        rem[v]=0
        for chosen in combinations(js,d):
            for i in chosen:
                rem[i]-=1
                es.append((v,i))
            yield from step()
            for _ in chosen: es.pop()
            for i in chosen: rem[i]+=1
        rem[v]=d
    yield from step()

def neighbor_lists(n,E):
    a=[[] for _ in range(n)]
    for p,q in E: a[p].append(q); a[q].append(p)
    return a

def connected(n,E):
    A=neighbor_lists(n,E)
    old={0}; work=[0]
    for a in work:
        for b in A[a]:
            if b not in old: old.add(b);work.append(b)
    return len(old)==n

def canonical(n,E):
    # All orders produced by BFS with arbitrary local neighbor orders.
    # Isomorphic graphs have exactly the same set of output encodings.
    N=neighbor_lists(n,E)
    best=None
    def visit(k,order,seen):
        nonlocal best
        if k==len(order):
            assert len(order)==n
            labels={v:j for j,v in enumerate(order)}
            key=tuple(sorted(tuple(sorted((labels[a],labels[b]))) for a,b in E))
            if best is None or key<best: best=key
            return
        new=[b for b in N[order[k]] if b not in seen]
        for extra in permutations(new):
            visit(k+1,order+extra,seen.union(extra))
    for a in range(n): visit(0,(a,),{a})
    return best

def unit_graph(n,E,bare):
    edges=[];cur=n
    for i,(a,b) in enumerate(E):
        if i in bare: edges.append((a,b))
        else:
            edges.extend(((a,cur),(cur,b)));cur+=1
    A=[0]*cur
    for a,b in edges: A[a]|=1<<b;A[b]|=1<<a
    return cur,A

def bitindex(v):return (v & -v).bit_length()-1

def is_acyclic(A,S):
    # Peel endpoints of degree <=1 using the induced adjacency masks.
    pending=S
    while pending:
        v=bitindex(pending);pending^=1<<v
        d=A[v]&S
        if d and d&(d-1):continue
        S^=1<<v
        pending|=d
    return not S

def has_tree_matching(A,S):
    while S:
        left=S
        while left:
            v=bitindex(left);left^=1<<v
            n=A[v]&S
            if not n:return False
            if not n&(n-1):
                S^=(1<<v)|n
                break
        else:return False
    return True

def exact_maximum(n,E,bare):
    N,A=unit_graph(n,E,bare)
    allbits=(1<<N)-1
    for k in range(n,-1,-1):
        if 2*k>N:continue
        for omitted in combinations(range(N),N-2*k):
            S=allbits
            for a in omitted:S^=1<<a
            if is_acyclic(A,S) and has_tree_matching(A,S):return k
    raise AssertionError("empty matching missing")


def components(n,edges):
    p=list(range(n))
    def root(x):
        while p[x]!=x:
            p[x]=p[p[x]]
            x=p[x]
        return x
    for a,b in edges:
        a,b=root(a),root(b)
        if a==b:return None
        p[a]=b
    return [root(i)for i in range(n)]

def independent(edges,I,n):
    return components(n,(edges[i]for i in I)) is not None

def common_size_at_least(G1,G2,goal,n):
    E=set(range(len(G1)))
    I=set()
    while len(I)<goal:
        Q=[]
        pred={}
        for e in E-I:
            if independent(G1,I|{e},n):
                Q.append(e);pred[e]=None
        halt=None
        for h in Q:
            if h not in I:
                if independent(G2,I|{h},n):
                    halt=h;break
                N=I
                X=G2
            else:
                N=E-I
                X=G1
            for g in N:
                if g not in pred and independent(X,I^{h,g},n):
                    Q.append(g);pred[g]=h
        if halt is None:return False
        P=set()
        while halt is not None:
            P.add(halt);halt=pred[halt]
        I^=P
        assert independent(G1,I,n)and independent(G2,I,n)
    return True

def pattern(n,E,B,X,F):
    D={u for e in F for u in e}
    if D&X or len(D)!=2*len(F):return False
    c1=components(n+1,((n,d)for d in D))
    c2=components(n,(e for e in B if not set(e)&X))
    if c2 is None:return False
    G1,G2=[],[]
    next_=n+1
    for a,b in E:
        if (a,b)in B:continue
        if a in X and b in X:continue
        if a in X or b in X:
            p=b if a in X else a
            G1.append((c1[n],c1[p]))
            G2.append((next_,next_+1));next_+=2
        else:
            G1.append((c1[a],c1[b]))
            G2.append((c2[a],c2[b]))
    return common_size_at_least(G1,G2,n-len(X)-len(D),next_)


def pattern_rainbow(n,E,B,X,F):
    D={u for e in F for u in e}
    if D&X or len(D)!=2*len(F):return False
    C=components(n,(e for e in B if not set(e)&X))
    if C is None:return False
    active=set(range(n))-X-D
    G,colors=[],[]
    k=n
    for a,b in E:
        if (a,b)in B:continue
        for y,z in ((a,b),(b,a)):
            if y not in active:continue
            if z in X:
                G.append((C[y],k));k+=1
            else:
                G.append((C[y],C[z]))
            colors.append((2*y,2*y+1))
    return common_size_at_least(G,colors,len(active),max(2*n,k))

def bigger(n,E,B,method):
    for a,b in combinations(range(n),2):
        if method(n,E,B,{a,b},()):return True
    for e in B:
        for a in range(n):
            if a not in e and method(n,E,B,{a},(e,)):return True
    return False
total=Counter()
for n in (4,6,8):
    graphs=set()
    for E in labeled_representatives(n):
        if connected(n,E) and all(connected(n,E[:i]+E[i+1:])for i in range(len(E))):
            graphs.add(canonical(n,E))
    c=Counter()
    for E in sorted(graphs):
        for bare in combinations(range(len(E)),4):
            B=frozenset(E[i]for i in bare)
            v=exact_maximum(n,E,bare)
            assert v in (n-3,n-2)
            assert bigger(n,E,B,pattern)==bigger(n,E,B,pattern_rainbow)==(v==n-2),(n,E,B,v)
            c[n-v]+=1
    total.update(c)
    print(n,"bridgeless cubic cores",len(graphs),"four-bare markings by loss",sorted(c.items()),flush=True)
print("all checks",sum(total.values()),sorted(total.items()),flush=True)

bare=tuple(sorted(((0,4),(1,5),(2,8),(3,9))))
center=((0,1),(1,2),(2,3),(0,3))
peripheral=[
 tuple(e for e in combinations(range(j,j+4),2)if e!=(j,j+1))
 for j in (4,8)
]
E=tuple(sorted(center+peripheral[0]+peripheral[1]+bare))
ids=tuple(E.index(e)for e in bare)
v=exact_maximum(12,E,ids)
assert v==9 and not bigger(12,E,frozenset(bare),pattern)and not bigger(12,E,frozenset(bare),pattern_rainbow)
print("order 12 doubled-tree fixture",v,"larger target",False,flush=True)

bare10=tuple(sorted(((0,2),(1,3),(0,6),(1,7))))
peripheral10=[
 tuple(e for e in combinations(range(j,j+4),2)if e!=(j,j+1))
 for j in (2,6)
]
E10=tuple(sorted(((0,1),)+peripheral10[0]+peripheral10[1]+bare10))
assert all(len(a)==3 for a in neighbor_lists(10,E10))
assert connected(10,E10) and all(connected(10,E10[:i]+E10[i+1:])for i in range(len(E10)))
left={(0,2),(1,3)}; right={(0,6),(1,7)}
assert not connected(10,[e for e in E10 if e not in left])
assert not connected(10,[e for e in E10 if e not in right])
assert all(connected(10,[e for e in E10 if e not in (a,b)])for a in left for b in right)
ids10=tuple(E10.index(e) for e in bare10)
v=exact_maximum(10,E10,ids10)
assert v==7 and not bigger(10,E10,frozenset(bare10),pattern)and not bigger(10,E10,frozenset(bare10),pattern_rainbow)
print("order 10 minimal doubled-tree fixture",v,"larger target",False,flush=True)
