from itertools import product, combinations_with_replacement
import random
rng=random.Random(20261230)
def sidon(n):
    s=[]
    for x in range(1,10000):
        t=s+[x]
        sums=[a+b for a,b in combinations_with_replacement(t,2)]
        if len(sums)==len(set(sums)): s=t
        if len(s)==n:return s
    raise AssertionError

cases=0; feasible=0; assignments=0; modular=0
for k in (2,3):
    labels=sidon(2*k); B=max(labels); d=k-1; M=d*B+1; C=M*B*B
    sets=[labels[2*i:2*i+2] for i in range(k)]
    # Enumerate every admissible pair of list choices and every aggregate copy count.
    for S in sets:
        for x,y in product(S,repeat=2):
            for t in range(d*B+1):
                if t+M*y*y==d*x+M*x*x:
                    assert x==y and t==d*x
                modular+=1
    choices=[]
    for i in range(k):
        js=[j for j in range(k) if j!=i]
        row=[]
        for x in sets[i]:
            for a in product(range(B+1),repeat=d):
                if sum(a)!=d*x:continue
                # Exact cheapest available odd marginal costs, plus compensation.
                cost=sum(sum(M*(2*r-1) for r in range(1,z+1)) for z in a)+d*(C-M*x*x)
                assert cost==d*C+M*sum((z-x)**2 for z in a)
                row.append((dict(zip(js,a)),cost))
        choices.append(row)
    pairs=[(i,j) for i in range(k) for j in range(i+1,k)]
    possible=[(i,j,x,y) for i,j in pairs for x in sets[i] for y in sets[j]]
    for _ in range(160):
        edges={e for e in possible if rng.randrange(2)}
        P={(i,j):{x+y for a,b,x,y in edges if (a,b)==(i,j)} for i,j in pairs}
        brute=any(all((i,j,x[i],x[j]) in edges for i,j in pairs) for x in product(*sets))
        best=None
        for rows in product(*choices):
            if all(rows[i][0][j]+rows[j][0][i] in P[i,j] for i,j in pairs):
                assignments+=1
                z=sum(row[1] for row in rows)
                best=z if best is None else min(best,z)
        assert (best==k*d*C)==brute and (best is None or best>=k*d*C)
        feasible+=brute; cases+=1
print(f'clique vs aggregate optimum instances {cases}; yes {feasible}; feasible aggregate assignments {assignments}; modular cases {modular}; all passed')
# Companion: compare ordinary individual choices against aggregate free forests.
from itertools import combinations, permutations
forest_cases=0; lift_cases=0
for _ in range(120):
    k=3; types=[]; individual=[]
    for t in range(rng.randrange(1,4)):
        ns=tuple(sorted(rng.sample(range(k),rng.randrange(1,k+1))))
        c=rng.randrange(len(ns)+1); m=rng.randrange(1,4)
        w=tuple(rng.randrange(-4,5) for _ in ns)
        types.append((ns,c,m,w))
        for j in range(m):
            individual.append([(tuple(S),sum(w[ns.index(v)] for v in S)) for S in combinations(ns,c)])
    # arbitrary allowed degrees at small side
    N=len(individual); lists=[{v for v in range(N+1) if rng.randrange(2)} for _ in range(k)]
    brute=None
    for states in product(*individual):
        deg=[0]*k
        for S,cc in states:
            for v in S:deg[v]+=1
        if all(deg[v] in lists[v] for v in range(k)):
            cost=sum(cc for S,cc in states)
            brute=cost if brute is None else min(brute,cost)
    opts=[]
    for ns,c,m,w in types:
        out=[]
        for a in product(range(m+1),repeat=len(ns)):
            if sum(a)!=c*m:continue
            # independent cyclic slot lift
            rows=[set() for _ in range(m)]; slot=0
            for v,z in zip(ns,a):
                for h in range(z):rows[(slot+h)%m].add(v)
                slot+=z
            assert all(len(row)==c for row in rows)
            assert all(sum(v in row for row in rows)==z for v,z in zip(ns,a))
            lift_cases+=1; out.append(a)
        opts.append(out)
    unrestricted=None; forest=None
    for states in product(*opts):
        deg=[0]*k; cost=0; parent=list(range(k+len(types))); acyclic=True
        def root(v):
            while parent[v]!=v:v=parent[v]
            return v
        for t,((ns,c,m,w),a) in enumerate(zip(types,states)):
            for v,z,cc in zip(ns,a,w):
                deg[v]+=z; cost+=z*cc
                if 0<z<m:
                    x=root(v); y=root(k+t)
                    if x==y:acyclic=False
                    else:parent[x]=y
        if all(deg[v] in lists[v] for v in range(k)):
            unrestricted=cost if unrestricted is None else min(unrestricted,cost)
            if acyclic:forest=cost if forest is None else min(forest,cost)
    assert brute==unrestricted==forest
    forest_cases+=1
baseline_cases=0
for _ in range(300):
    h=rng.randrange(1,5); n=rng.randrange(h,7)
    a=[rng.randrange(-10,11) for _ in range(n)]
    r=[rng.randrange(1,5) for _ in range(h)]
    val=min(sum(x*y for x,y in zip(r,S)) for S in permutations(a,h))
    assert val==sum(x*y for x,y in zip(sorted(r,reverse=True),sorted(a)[:h]))
    baseline_cases+=1
print(f'weighted forest optimum cases {forest_cases}; cyclic lifts {lift_cases}; baseline rearrangements {baseline_cases}; all passed')
