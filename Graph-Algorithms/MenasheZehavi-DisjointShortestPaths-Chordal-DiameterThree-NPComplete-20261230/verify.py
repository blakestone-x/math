from itertools import product, combinations
from collections import deque
from functools import lru_cache
import random

def clauses(n):
    return [tuple((i+1)*s[i] for i in range(n) if s[i]) for s in product((-1,0,1), repeat=n) if any(s)]

def check(F):
    vset={abs(x) for c in F for x in c}
    sg={x for c in F for x in c}
    if not F or any(i not in sg or -i not in sg for i in vset): return None
    occ=[(ci,x) for ci,c in enumerate(F) for x in c]
    M=len(occ); C=len(F)
    succ=[-1]*M
    for i in vset:
        L=[j for j,(_,x) in enumerate(occ) if abs(x)==i]
        for j,k in zip(L,L[1:]+L[:1]): succ[j]=k
    D=[set() for _ in occ]; indeg=[0]*M
    for j,k in enumerate(succ):
        u,v=(j,k) if occ[j][1]>0 else (k,j)
        if v not in D[u]: D[u].add(v); indeg[v]+=1
    Q=deque(j for j in range(M) if not indeg[j]); R=[0]*M
    t=0
    while Q:
        u=Q.popleft();t+=1;R[u]=t
        for v in D[u]:
            indeg[v]-=1
            if not indeg[v]: Q.append(v)
    assert t==M
    # l_j=j, d_j=M+j, b_j=2M+j, occurrence terminals 3M+2j,
    # clause terminals 5M+2c. All vertices encoded by bits.
    n=5*M+2*C; G=[0]*n
    def edge(u,v):
        assert u!=v
        G[u]|=1<<v;G[v]|=1<<u
    for S in (range(2*M),range(2*M,3*M)):
        for u,v in combinations(S,2):edge(u,v)
    for a in range(2*M):
        rank=0 if a<M else R[a-M]+R[succ[a-M]]
        for j in range(M):
            if rank<=2*R[j]:edge(a,2*M+j)
    pairs=[]
    for j,k in enumerate(succ):
        s=3*M+2*j;t=s+1;pairs.append((s,t,3))
        for a in (j,M+j): edge(s,a)
        for b in (2*M+j,2*M+k): edge(t,b)
    for c in range(C):
        s=5*M+2*c;t=s+1;pairs.append((s,t,2))
        for j,(ci,_) in enumerate(occ):
            if ci==c:edge(s,j);edge(t,j)
    allbits=(1<<n)-1
    def bits(x):
        while x:
            l=x&-x;yield l.bit_length()-1;x^=l
    # Maximum-cardinality search; previously numbered neighbors must clique.
    chosen=0;weights=[0]*n
    for _ in range(n):
        u=max(bits(allbits^chosen),key=lambda j:weights[j])
        near=G[u]&chosen
        assert all(not (near&~((1<<v)|G[v])) for v in bits(near))
        chosen|=1<<u
        for v in bits(G[u]&~chosen):weights[v]+=1
    # BFS diameter bound: union of all neighborhoods at distance 1,2,3.
    for s in range(n):
        reach=front=1<<s
        for _ in range(3):
            nxt=0
            for u in bits(front):nxt|=G[u]
            front=nxt&~reach
            reach|=nxt
        assert reach==allbits
    # Extract shortest-path supports from the actual graph rather than rank rules.
    options=[]
    for s,t,dist in pairs:
        assert not (G[s]>>t&1)
        common=G[s]&G[t]
        if common:
            assert dist==2
            options.append(tuple(1<<u for u in bits(common)))
        else:
            assert dist==3
            opt={ (1<<u)|(1<<v) for u in bits(G[s]) for v in bits(G[t]&G[u]) }
            assert opt
            options.append(tuple(sorted(opt)))
    assert any(d==3 for _,_,d in pairs)
    # All actual shortest paths packed by generic exact support search.
    @lru_cache(None)
    def solve(todo,used):
        if not todo:return True
        viable=[(tuple(v for v in options[i] if not(v&used)),i) for i in bits(todo)]
        opt,i=min(viable,key=lambda z:len(z[0]))
        return any(solve(todo^(1<<i),used|v) for v in opt)
    sat=any(all(any(((x>0)==bool(mask>>(abs(x)-1)&1)) for x in c) for c in F)
            for mask in range(1<<max(vset)))
    assert solve((1<<len(options))-1,0)==sat
    return sat,n,M

def main():
    stats=[0,0,0,0]
    seen=set()
    def test(F):
        F=tuple(sorted(F))
        if F in seen:return
        seen.add(F)
        r=check(F)
        if r is not None:
            sat,n,M=r;stats[not sat]+=1;stats[2]=max(n,stats[2]);stats[3]=max(M,stats[3])
    for n in (1,2):
        C=clauses(n)
        for m in range(1,len(C)+1):
            for F in combinations(C,m):test(F)
    rng=random.Random(2100)
    for n in (3,4):
        C=clauses(n)
        test(C)
        for _ in range(500):
            test(rng.sample(C,rng.randrange(2,min(12,len(C))+1)))
    print('Distinct formulas examined:',len(seen))
    print('Both-sign nontrivial formulas tested:',stats[0]+stats[1])
    print('SAT:',stats[0],'UNSAT:',stats[1])
    print('Largest graph:',stats[2],'vertices; largest occurrence count:',stats[3])
    print('All exact SAT/shortest-path packing, chordality, diameter and distance checks passed.')
if __name__=='__main__':main()

