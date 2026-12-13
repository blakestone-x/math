"""Independent finite diagnostics for transverse cuts. Uses only integer arithmetic."""
from itertools import product,combinations
V=((1,0),(0,1),(-1,0),(0,-1))
def gap_supports(j,count):
    endpoints={(-x,-y) for x,y in [V[j],V[(j+1)%4]]}
    return [endpoints] if count==1 else [{v} for v in endpoints]
def patterns(a,b):
    grid=list(product(range(a),range(b)))
    for pairs in combinations(grid,a+b-1):
        if len({i for i,j in pairs})<a or len({j for i,j in pairs})<b: continue
        if all((i-I)*(j-J)>=0 for (i,j),(I,J) in combinations(pairs,2)):
            yield pairs
checks=0
for lengths in product((1,2),repeat=4):
    if any(lengths[j]==lengths[j+2]==1 for j in (0,1)): continue
    sides=[gap_supports(j,l) for j,l in enumerate(lengths)]
    for E,F in product(patterns(lengths[0],lengths[2]),patterns(lengths[1],lengths[3])):
        for x in range(4):
            if lengths[x]!=2: continue
            for m,T in enumerate(sides[x]):
                edges=(E,F)[x%2]
                assert 1<=sum(e[x//2]==m for e in edges)<=2
            opposite=[set.intersection(*sides[(x+j)%4]) for j in [1,3]]
            choices=[T for T in sides[x] if not any(T&C for C in opposite)]
            assert choices
            checks+=1
for x,y in product(range(4),repeat=2):
    if (x-y)%2==0: continue
    def normal(a):
        u,v=V[(a+1)%4],V[(a+2)%4]
        return u[0]+v[0],u[1]+v[1]
    (a,b),(c,d)=normal(x),normal(y)
    assert a*c+b*d==0 and abs(a*d-b*c)==2
print("saturated cut graphs and viable single choices:",checks)
balances=0
for n,i,d in product(range(756,805),[0,1],range(1,5)):
    b=n-i-4
    for L in range(n//2-6,n//2+1):
        if (L-1)*(n+1)+2>n*(n-1)//2: continue
        s=b-1-d
        for side in range(s-L+2,L-1):
            for u in (1+side,1+s-side):
                assert u>=372 and L-u-1<=5
                if d==1: assert u>=375 and L-u-1<=2
                for loss in range(5):
                    v=u-1-loss+2
                    assert v>=369 and L-v-1<=8
                    if d==1:
                        assert v>=372 and L-v-1<=5
                        assert (v-2-5+1)//2>=3
                    for N in (u,v):
                        r=N//2
                        for cut in (r,r+1): assert min(cut,N-cut)>22*(L-1-N)+6
                    balances+=1
print("integer open-side balances, losses and split dimensions:",balances)
