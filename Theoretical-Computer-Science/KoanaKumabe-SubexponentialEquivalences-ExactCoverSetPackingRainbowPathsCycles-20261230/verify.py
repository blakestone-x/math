"""Finite regression checks of grouped exact-cover/packing and rainbow graph reductions."""
from itertools import combinations, product
from random import Random
from collections import defaultdict,deque
def construct(k,N,E):
    pairs=list(combinations(range(k),2)); groups=[('v',i) for i in range(k)]+[('e',i,j) for i,j in pairs];L=(N-1).bit_length()
    U=set(groups)
    for i,j in pairs:
        for q in (i,j):
            for b in range(L):
                for bit in (0,1):U.add((q,i,j,b,bit))
    opts={g:[] for g in groups}
    for i in range(k):
        for v in range(N):
            s={('v',i)}
            for a,b in pairs:
                if i not in (a,b):continue
                s.update((i,a,b,z,(v>>z)&1) for z in range(L))
            opts[('v',i)].append(s)
    for i,j in pairs:
        for u,v in E[i,j]:
            s={('e',i,j)}
            for q,x in [(i,u),(j,v)]:
                s.update((q,i,j,z,1-((x>>z)&1)) for z in range(L))
            opts[('e',i,j)].append(s)
    return U,groups,opts
def make_graph(groups,opts,closed=False,directed=False):
    A=defaultdict(list);m=len(groups)+1
    def add(u,v,c):
        A[u].append((v,c))
        if not directed:A[v].append((u,c))
    for j,g in enumerate(groups):
        for S in opts[g]:
            u=j
            colors=sorted(S,key=str)
            for i,c in enumerate(colors):
                v=j+1 if i==len(colors)-1 else m
                if v==m:m+=1
                add(u,v,c);u=v
    if closed:add(len(groups),0,('close',))
    return A,m
def rainbow_search(A,s,t,cycle=False,palette=None):
    def dfs(v,seen,colors):
        for u,c in A[v]:
            if c in colors:continue
            if cycle and u==s and len(seen)>=3:
                if palette is None or colors|{c}==palette:return True
            if u in seen:continue
            if not cycle and u==t:
                if palette is None or colors|{c}==palette:return True
                continue
            if dfs(u,seen|{u},colors|{c}):return True
        return False
    return dfs(s,{s},set())
rng=Random(20261230)
tests=cycles=groups_checked=0
for k,N,R in [(2,2,55),(2,3,25),(3,2,40)]:
    for repeat in range(R):
        E={(i,j):{(u,v) for u in range(N) for v in range(N) if rng.randrange(2)} for i,j in combinations(range(k),2)}
        yes=any(all((v[i],v[j]) in E[i,j] for i,j in E) for v in product(range(N),repeat=k))
        U,groups,opts=construct(k,N,E)
        feasible=False;exact=False
        for choice in product(*(opts[g] for g in groups)):
            union=set().union(*choice);disjoint=len(union)==sum(map(len,choice))
            feasible|=disjoint;exact|=(disjoint and union==U)
            groups_checked+=1
        assert feasible==exact==yes
        if k==2 and N==2:
            all_opts=[S for g in groups for S in opts[g]]
            assert any(len(set().union(*S))==sum(map(len,S)) for S in combinations(all_opts,len(groups)))==yes
        for directed in (False,True):
            A,m=make_graph(groups,opts,directed=directed)
            palette={c for v in A for u,c in A[v]}
            assert rainbow_search(A,0,len(groups))==yes
            assert rainbow_search(A,0,len(groups),palette=palette)==yes
            # Every s-t path in grouped branches has group-length sum.
            if all(opts[g] for g in groups):
                D={0:0};q=deque([0])
                while q:
                    v=q.popleft()
                    for u,c in A[v]:
                        if u not in D:D[u]=D[v]+1;q.append(u)
                assert D[len(groups)]==sum(len(opts[g][0]) for g in groups)
                if yes:assert D[len(groups)]==len(U)
            A,m=make_graph(groups,opts,closed=True,directed=directed)
            # Search all start vertices, not just closing-edge cycles.
            assert any(rainbow_search(A,s,s,cycle=True) for s in range(m))==yes
            cycles+=1
        tests+=1
print(f'Clique / grouped packing / exact cover / rainbow s-t paths: {tests} instances, {groups_checked} group selections')
print(f'All-start directed/undirected rainbow cycle comparisons: {cycles}')
print('PASS')
