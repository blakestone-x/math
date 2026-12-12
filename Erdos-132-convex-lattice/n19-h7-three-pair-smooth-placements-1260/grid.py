"""Extending eight vertices of a 9, 10 or 11 grid in I, cf. batch 1216."""
from itertools import combinations, combinations_with_replacement, product

def replay(n,p):
    assert all(p%i for i in range(2,p))
    w=next(t for t in range(2,p) if pow(t,n,p)==1 and all(pow(t,k,p)!=1 for k in range(1,n)))
    grid=[(pow(w,i,p),pow(w,-i,p)) for i in range(n)]
    def dis(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
    D=set(dis(grid[0],u) for u in grid[1:])
    assert len(D)==n//2 and 0 not in D
    budget=7-len(D)
    def canon(I):return min(tuple(sorted((a*(x-i))%n for x in I)) for i in I for a in [1,-1])
    orbits=sorted(set(canon(I) for I in combinations(range(n),8)))
    total=triples=0
    for I in orbits:
        K=[grid[i] for i in I]
        assert {dis(a,b) for a,b in combinations(K,2)}==D
        Q=set()
        for a,b,c in combinations(K,3):
            m,h=b[1]-a[1],b[0]-a[0]
            q,s=c[1]-a[1],c[0]-a[0]
            inv=pow(m*s-h*q,-1,p)
            for x,y,z in product(D,repeat=3):
                U=(((x-y)*s-(x-z)*h)*inv%p,((x-z)*m-(x-y)*q)*inv%p)
                if U in grid:continue
                if dis(U,a)!=x:continue
                if len({dis(U,v) for v in K}-D)<=budget:
                    Q.add(U)
        total+=len(Q)
        for L in combinations_with_replacement(Q,3):
            new={dis(a,b) for a,b in combinations(K+list(L),2)}-D
            if len(new)>budget:continue
            triples+=1
            assert len(new)==budget
            for a in L:
                assert all(sum(dis(a,b)==r for b in K)!=1 for r in new)
    print('grid, prime, eight-subset orbits, residues, triples:',n,p,len(orbits),total,triples)
for n,p in [(9,1009),(10,1021),(11,1013)]:
    replay(n,p)
