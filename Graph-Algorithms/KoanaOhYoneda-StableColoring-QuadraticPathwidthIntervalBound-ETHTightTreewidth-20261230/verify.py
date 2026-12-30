"""Finite diagnostics of geometric orientation and DP join; not a proof."""
from random import Random
from itertools import product, permutations

def ranks_orientation(intervals):
    n=len(intervals);rank=[0]*n
    def strict_contains(i,j):
        l,r=intervals[i];L,R=intervals[j]
        return l<=L<=R<=r and (l,r)!=(L,R)
    def get(i):
        if not rank[i]:rank[i]=1+max((get(j) for j in range(n) if strict_contains(j,i)),default=0)
        return rank[i]
    for i in range(n):get(i)
    blocks=[-1]*n
    for q in range(1,max(rank)+1):
        L=sorted([i for i in range(n) if rank[i]==q],key=lambda i:intervals[i])
        idx=0;b=0
        while idx<len(L):
            r=intervals[L[idx]][1];b+=1
            while idx<len(L) and intervals[L[idx]][0]<=r:
                blocks[L[idx]]=b;idx+=1
    adj=[[] for _ in intervals]
    for i in range(n):
        for j in range(i):
            l,r=intervals[i];L,R=intervals[j]
            if max(l,L)>min(r,R):continue
            if rank[i]!=rank[j]:a,b=(i,j) if rank[i]>rank[j] else (j,i)
            elif blocks[i]==blocks[j]:a,b=i,j
            else:
                assert abs(blocks[i]-blocks[j])==1
                a,b=(i,j) if blocks[i]%2==0 else (j,i)
            adj[a].append(b)
    return rank,blocks,adj

def union(intervals):
    if not intervals:return None
    s=sorted(intervals);l,r=s[0]
    for L,R in s[1:]:
        assert L<=r,(s,L,r)
        r=max(r,R)
    return (l,r)

def check_intervals(intervals):
    rank,blocks,adj=ranks_orientation(intervals)
    n=len(intervals)
    omega=max(sum(l<=x<=r for l,r in intervals) for I in intervals for x in I)
    indeg=[0]*n
    for u in range(n):
        for v in adj[u]:indeg[v]+=1
    todo=[u for u in range(n) if indeg[u]==0]
    for u in todo:
        for v in adj[u]:
            indeg[v]-=1
            if not indeg[v]:todo.append(v)
    assert len(todo)==n
    checks=0;max_reach=0;max_cover=0
    for s in range(n):
        reach=[s];parent={s:None}
        for u in reach:
            for v in adj[u]:
                if v not in parent:parent[v]=u;reach.append(v)
        assert len(reach)<=16*omega*omega
        selected=set();prev=None
        for q in range(rank[s],0,-1):
            R=[u for u in reach if rank[u]>=q]
            U=union([intervals[u] for u in R])
            ext=[]
            if prev is None or U[0]<prev[0]: ext.append(min(R,key=lambda u:intervals[u][0]))
            if prev is None or U[1]>prev[1]: ext.append(max(R,key=lambda u:intervals[u][1]))
            for v in ext:
                assert rank[v]==q
                path=[v]
                while parent[path[-1]] is not None and rank[parent[path[-1]]]==q:path.append(parent[path[-1]])
                bset={blocks[u] for u in path};assert len(bset)<=2
                for b in bset:
                    members=[u for u in path if blocks[u]==b]
                    selected.add(min(members,key=lambda u:intervals[u][0]))
                    selected.add(max(members,key=lambda u:intervals[u][1]))
            assert U==union([intervals[u] for u in selected])
            for v in reach:
                if rank[v]==q:
                    l,r=intervals[v]
                    assert any(rank[u]>=q and (l<=intervals[u][0]<=r or l<=intervals[u][1]<=r) for u in selected)
            prev=U;checks+=1
        assert len(selected)<=8*omega;max_cover=max(max_cover,len(selected));max_reach=max(max_reach,len(reach))
    return checks,max_reach,max_cover

def states(n,edges,prefs,B,k):
    # Compute exact feasible bag-color/order states independently using full
    # color assignment enumeration and transitive envy closure.
    S=set()
    for col in product(range(k),repeat=n):
        r=[0]*n
        for u,v in edges:
            if col[u]==col[v]:break
            if prefs[u][col[v]]<prefs[u][col[u]]:r[u]|=1<<v
            if prefs[v][col[u]]<prefs[v][col[v]]:r[v]|=1<<u
        else:
            for v in range(n):
                for u in range(n):
                    if r[u]>>v&1:r[u]|=r[v]
            if any(r[u]>>u&1 for u in range(n)):continue
            for pi in permutations(B):
                if all(not(r[u]>>v&1) for i,u in enumerate(pi) for v in pi[:i]):
                    S.add((tuple(col[u] for u in B),pi))
    return S

def join_test(rng,rounds=450):
    yes=0;tests=0
    for _ in range(rounds):
        a=rng.randrange(1,4);b=rng.randrange(1,3);c=rng.randrange(1,3);n=a+b+c;k=rng.randrange(2,4)
        S=list(range(a));P=list(range(a,a+b));Q=list(range(a+b,n))
        prefs=[]
        for u in range(n):
            p=list(range(k));rng.shuffle(p);prefs.append(p)
        e1=[(u,v) for u in S+P for v in S+P if u<v and rng.random()<.5]
        e2=[(u,v) for u in S+Q for v in S+Q if u<v and (u in Q or v in Q) and rng.random()<.5]
        # Shared bag edges assigned to child 1 only.
        mapping={u:i for i,u in enumerate(S+Q)}
        T1=states(a+b,e1,prefs[:a+b],S,k)
        T2=states(a+c,[(mapping[u],mapping[v]) for u,v in e2],[prefs[u] for u in S+Q],S,k)
        T=states(n,e1+e2,prefs,S,k)
        assert T==T1&T2,(n,e1,e2,prefs)
        tests+=len(T1|T2|T);yes+=bool(T)
    print('join tests',rounds,'state comparisons',tests,'nonempty roots',yes)

if __name__=='__main__':
    rng=Random(20261230);total=0;mx=0;mc=0
    for t in range(500):
        n=rng.randrange(1,45);intervals=[]
        for _ in range(n):
            l=rng.randrange(50);r=l+rng.randrange(14)
            intervals.append((l,r))
        a,b,c=check_intervals(intervals);total+=a;mx=max(mx,b);mc=max(mc,c)
    # A long chain of overlapping intervals (clique 2) and deep containment with
    # equal intervals and endpoint ties.
    for intervals in [[(i,i+1) for i in range(200)],[(i,100-i) for i in range(50)]+[(50,50)]*5]:
        a,b,c=check_intervals(intervals);total+=a;mx=max(mx,b);mc=max(mc,c)
    print('interval instances',502,'rank-cover checks',total,'max reachable',mx,'max selected',mc)
    join_test(rng)
