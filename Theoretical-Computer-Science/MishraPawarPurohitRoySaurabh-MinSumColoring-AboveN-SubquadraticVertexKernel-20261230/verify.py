"""Finite diagnostics of the expansion kernel; no independent-set heuristic."""
from random import Random
from itertools import product

def exact(S,I,E,F,k):
    # S is a vertex cover and I is independent. Given S coloring, its cheapest
    # legal extension to I is separable, so exhaustive enumeration suffices.
    S=sorted(S)
    adj={u:set() for u in S+list(I)}
    for u,v in E:adj[u].add(v);adj[v].add(u)
    c={}
    def dfs(j,cost):
        if cost>k:return False
        if j==len(S):
            w=cost
            for v in I:
                banned={c[u] for u in adj[v]};a=1
                while a in banned:a+=1
                w+=a-1
                if w>k:return False
            return True
        u=S[j]
        for col in range(2 if u in F else 1,k-cost+2):
            if any(c.get(v)==col for v in adj[u]):continue
            c[u]=col
            if dfs(j+1,cost+col-1):return True
            del c[u]
        return False
    return dfs(0,0)

def expand(S,I,E,t):
    # Cloned bipartite graph. DFS-augmentation maximum matching.
    adj={x:[v for v in sorted(I) if tuple(sorted((x,v))) in E] for x in S}
    rev={v:[(x,i) for x in S if v in adj[x] for i in range(t)] for v in I}
    mate={}
    def augment(a,seen):
        x,i=a
        for b in adj[x]:
            if b in seen:continue
            seen.add(b)
            if b not in mate or augment(mate[b],seen):
                mate[b]=a;return True
        return False
    for x in sorted(S):
        for i in range(t):augment((x,i),set())
    partner={a:b for b,a in mate.items()}
    Y={v for v in I if v not in mate};Q=sorted(Y);A=set()
    assert Y
    for y in Q:
        for a in rev[y]:
            if mate.get(y)==a:continue
            if a in A:continue
            A.add(a);assert a in partner
            b=partner[a]
            if b not in Y:Y.add(b);Q.append(b)
    X={x for x,i in A}
    assert X and Y and all(adj[x] for x in X)
    assert all((x,i) in A for x in X for i in range(t))
    assert all(x in X for y in Y for x in S if tuple(sorted((x,y))) in E)
    assert all(partner[x,i] in Y for x in X for i in range(t))
    return X,Y

if __name__=='__main__':
    rng=Random(20261230);steps=0;removed=0;checked=0;yes=0;gadgets=0
    for trial in range(420):
        s=rng.randrange(1,6);l=rng.randrange(0,31);k=rng.randrange(1,13)
        S=set(range(s));I=set(range(s,s+l))
        E={(u,v) for u in S for v in S if u<v and rng.random()<.4}
        E|={(u,v) for u in S for v in I if rng.random()<.4}
        E|={(rng.randrange(s),v) for v in I if not any((u,v) in E for u in S)}
        t=1
        while t*(t+1)//2<=k:t+=1
        F=set();val=exact(S,I,E,F,k);checked+=1;yes+=val
        while len(I)>t*len(S):
            X,Y=expand(S,I,E,t);steps+=1;removed+=len(Y)
            I-=Y;E={e for e in E if not any(v in Y for v in e)};F|=X
            assert val==exact(S,I,E,F,k)
        if F:
            gadgets+=1
            Q={s+l+i for i in range(k+1)};E|={(u,v) for u in F for v in Q};I|=Q
            assert val==exact(S,I,E,set(),k)
            assert len(S)+len(I)<=len(S)*(t+1)+k+1
    print('small exact-cover instances',checked,'yes',yes)
    print('expansion reductions',steps,'deleted independent vertices',removed,'shared forcing gadgets',gadgets)
