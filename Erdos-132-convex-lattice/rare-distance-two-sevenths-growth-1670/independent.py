"""Separate exact diagnostics for the shell-split audit. Standard library only."""
from fractions import Fraction as F
from itertools import product
from collections import Counter,defaultdict
if not __debug__: raise RuntimeError("run with assertions enabled")

def mul(a,b):
    return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def sub(a,b): return a[0]-b[0],a[1]-b[1]
def norm(a): return a[0]**2+a[1]**2
def dist(a,b): return norm(sub(a,b))

# Actual inverse-image center coincidences, both orders including ties.
# Anchors are scaled by 5, so each unit-step oriented pair of partners
# is disjoint from all others. Rotations are quarter-turns.
O=(0,0)
rot=[(1,0),(0,1),(-1,0),(0,-1)]
shells=defaultdict(list)
for x,y in product(range(-8,9),repeat=2):
    if x or y: shells[x*x+y*y].append((5*x,5*y))
rs=sorted(shells,key=lambda k:-len(shells[k]))[:10]
pairs=Counter(); runs=0; surviving=0
for k in range(1,len(rs)+1):
    P=sum((shells[t] for t in rs[:k]),[])
    m=len(P)
    for cap,sign in product(range(1,5),(-1,1)):
        centers=[]; images=[]; occ=Counter()
        for i in P:
            choices=[(mul(b,sub(O,i)),b) for b in rot]
            w,b=max((x for x in choices if occ[x[0]]<cap),key=lambda x:occ[x[0]])
            occ[w]+=1
            Q={mul(b,sub(z,i)) for z in P if sign*(norm(i)-norm(z))>=0}
            assert all(norm(sub(t,w)) in [25*r for r in rs[:k]] for t in Q)
            centers.append(w);images.append(Q)
        assert max(occ.values())==cap
        surviving+=sum(map(len,images))
        assert 2*sum(map(len,images))>=m*m
        same=other=mass=0
        for i,j in product(range(m),repeat=2):
            h=len(images[i]&images[j])
            mass+=h
            if centers[i]==centers[j]:
                pairs["same center"]+=1
                if i!=j: pairs["off diagonal same"]+=1
                assert h<=m
                same+=h
            else:
                pairs["distinct center"]+=1
                assert h<=2*k*k
                other+=h
        assert same<=m*m*cap and other<=2*k*k*m*m
        union=set.union(*images)
        assert sum(map(len,images))**2<=len(union)*mass
        runs+=1
print("Actual normalized support tests:",runs,"surviving images:",surviving)
print("Ordered center-pair counts:",sorted(pairs.items()))

# Reblock after heterogeneous splits. Tests and owners are selected
# from the kept subset, while all ranks still refer to the full array.
def steep(i,j):
    return 10*abs(i[1]-j[1])>abs(i[0]-j[0])
def ordered_segments(A,B):
    return [A[i:i+B] for i in range(0,len(A)-B+1,B)]
segments=checks=units=0
for amp in (1,2,3,4):
    A=[(40*i,amp*((i*i)%11-5)) for i in range(160)]
    B=max(8,max(sum(steep(x,y) for y in A) for x in A))
    ranks={d:j for j,d in enumerate(sorted({dist(x,y) for x in A for y in A}))}
    for p in range(2,14):
        for offset in (0,1):
            left=[x for i,x in enumerate(A) if (i%p<(p+1)//2)==offset]
            if 2*len(left)<len(A):continue
            groups=ordered_segments(left,B)
            full=[tuple(G[j:j+3]) for G in groups for j in range(0,len(G)-2,3)]
            owners=[g[0] for g in full]
            active=Counter()
            for z in left:
                for G in groups:
                    W=[ranks[dist(x,z)] for x in G if not steep(x,z)]
                    if W:
                        for h in range(min(W),max(W)): active[z,h]+=1
            assert max(active.values(),default=0)<=16
            assert sum(active.values())<=16*len(ranks)*len(left)
            for z in owners:
                failed=0
                for T in full:
                    if any(steep(x,z) for x in T):
                        failed+=1;continue
                    W=[ranks[dist(x,z)] for x in T]
                    units+=max(W)-min(W)
                    checks+=1
                    assert all(active[z,h]>0 for h in range(min(W),max(W)))
                assert failed<=B
            segments+=len(groups)
print("Reblocked groups, usable pairs, verified rank units:",segments,checks,units)

a,z=F(2,7),F(1,24)
# Optimizing max{2/3,3/4-2z} + z gives the heavy threshold.
assert 1-z-max(F(2,3),F(3,4)-2*z)==F(7,24)
assert 1-F(7,96)-F(7,12)==F(11,32)
raw=[(1,1,2,0),(F(1,2),1,F(5,2),0),(0,1,1,2),(0,F(7,6),2,F(1,2))]
limits=[]; powers=[]
for b,m,r,t in raw:
    # B^b m^m r^r R^t before division by r*m^3.
    power=m+r-4
    B=b+2-F(r-1,2)
    q=6-(r-1)-power
    n=power+F(2,3)*t
    assert 0<=r-1<=2 and q<=4*B
    limits.append(-n/B)
    powers.append(n+B*a)
assert limits==[F(2,5),F(2,7),F(1,3),F(1,3)]
assert powers==[F(-2,7),0,F(-2,21),F(-1,14)]
assert 1-a/4==F(13,14) and a/5==F(2,35)
print("Off-shell thresholds:",", ".join(map(str,limits)))
print("Net powers:",", ".join(map(str,powers)))

