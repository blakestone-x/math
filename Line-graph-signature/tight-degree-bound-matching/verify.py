#!/usr/bin/env python3
"""Exact five-bare audit and independent tight-pattern cross-check."""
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


def tight_pair(n,E,B,X):
    if any(a in X and b in X for a,b in E):
        return False
    Y=set(range(n))-X
    C=components(n,(e for e in B if set(e)<=Y))
    if C is None:
        return False
    P=[a if b in X else b for a,b in E if (a,b) not in B and ((a in X)!=(b in X))]
    if len(set(P))!=len(P):
        return False
    A=Y-set(P)
    G,colors=[],[]
    for a,b in E:
        if (a,b) in B or a not in Y or b not in Y:
            continue
        for u in (a,b):
            if u in A:
                G.append((C[a],C[b]))
                colors.append((2*u,2*u+1))
    return common_size_at_least(G,colors,len(A),2*n)

def reaches_tight(n,E,B,k):
    return any(tight_pair(n,E,B,set(X)) for X in combinations(range(n),k))

totals={}
witnesses={}
for s in (2,5,8):
    k=(s+1)//3
    total=Counter()
    for n in (4,6,8):
        graphs=set()
        for E in labeled_representatives(n):
            if connected(n,E) and all(connected(n,E[:i]+E[i+1:]) for i in range(len(E))):
                graphs.add(canonical(n,E))
        c=Counter()
        for E in sorted(graphs):
            for bare in combinations(range(len(E)),s):
                B=frozenset(E[i] for i in bare)
                v=exact_maximum(n,E,bare)
                assert v<=n-k and (s!=5 or v>=n-3)
                assert reaches_tight(n,E,B,k)==(v==n-k),(s,n,E,B,v)
                c[n-v]+=1
                if s==5: witnesses.setdefault(n-v,(n,E,tuple(sorted(B))))
        total.update(c)
        print(s,n,"bridgeless cubic cores",len(graphs),"markings by loss",sorted(c.items()),flush=True)
    totals[s]=total
print("all checks",sum(sum(t.values()) for t in totals.values()),flush=True)
for loss, (n,E,B) in sorted(witnesses.items()):
    print("first five-bare witness",loss,n,E,B,flush=True)
n,E,B=witnesses[2]
X=next(X for X in combinations(range(n),2) if tight_pair(n,E,set(B),set(X)))
print("upper fixture exposed originals",X)
for drop in combinations(range(n+len(E)-len(B)),n+len(E)-len(B)-2*(n-2)):
    if set(drop)&set(range(n))!=set(X):continue
    N,A=unit_graph(n,E,[E.index(e) for e in B])
    S=((1<<N)-1)^sum(1<<a for a in drop)
    if is_acyclic(A,S) and has_tree_matching(A,S):
        print("upper fixture selected marked links",tuple(e for i,e in enumerate(f for f in E if f not in B) if n+i not in drop)); break
n=10
E=tuple(sorted(tuple(sorted(e)) for e in [(i,(i+1)%n) for i in range(n)]+[(i,i+n//2) for i in range(n//2)]))
B={(0,9),(2,3),(2,7),(4,9),(5,6),(6,7),(7,8),(8,9)}
assert all(len(a)==3 for a in neighbor_lists(n,E))
assert connected(n,E) and all(connected(n,E[:i]+E[i+1:]) for i in range(len(E)))
assert tight_pair(n,E,B,{1,7,9}) and exact_maximum(n,E,tuple(E.index(e) for e in B))==7
print("order 10 eight-bare equality: 7 pairs, exposed originals (1, 7, 9)")
