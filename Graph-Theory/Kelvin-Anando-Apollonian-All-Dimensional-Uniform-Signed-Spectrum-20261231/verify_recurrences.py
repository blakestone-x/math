"""Exact finite checks for Apollonian incidence/Gram identities (not a proof of convergence)."""
from collections import Counter
from itertools import combinations

def run(d, active_count, max_stage):
    seed_n = d + 3  # d+2 clique vertices and one inactive isolated vertex
    adj = [set(range(d+2))-{i} if i<d+2 else set() for i in range(seed_n)]
    active = list(combinations(range(d+2), d+1))[:active_count]
    birth = [0]*seed_n
    incidence_at_birth = [sum(v in Q for Q in active) for v in range(seed_n)]
    snapshots = []
    counts = Counter()
    for m in range(max_stage+1):
        inc = Counter(v for Q in active for v in Q)
        p = Counter(tuple(sorted((u,v))) for Q in active for u,v in combinations(Q,2))
        for v,j in enumerate(birth):
            assert inc[v] == incidence_at_birth[v]*d**(m-j)
            counts["vertex_incidence"] += 1
        for k,(n,deg0,p0) in enumerate(snapshots):
            for u in range(n):
                assert (len(adj[u])-deg0[u])*(d-1) == incidence_at_birth[u]*(d**(m-birth[u])-d**(k-birth[u]))
                counts["degree"] += 1
            for u,v in combinations(range(n),2):
                actual=sum(x>=n for x in adj[u]&adj[v])
                expect=p0[(u,v)]*sum((d-1)**t for t in range(m-k))
                assert actual==expect,(d,k,m,u,v,actual,expect)
                counts["pair_common_late"] += 1
        snapshots.append((len(adj),[len(s) for s in adj],p))
        if m==max_stage: break
        nxt=[]
        for Q in active:
            v=len(adj); adj.append(set(Q)); birth.append(m+1); incidence_at_birth.append(d+1)
            for u in Q: adj[u].add(v)
            nxt.extend(tuple(sorted((v,)+tuple(x for x in Q if x!=u))) for u in Q)
        assert len(set(nxt))==len(nxt)
        counts["birth"]+=len(active)
        active=nxt
    return counts

if __name__=="__main__":
    total=Counter()
    for d,max_stage in [(2,5),(3,4),(4,3),(5,3)]:
        for a in sorted({1,2,d+2}):
            total.update(run(d,a,max_stage))
    print(dict(sorted(total.items())))
