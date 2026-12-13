"""Independent masked-block and rational breakpoint checks for the 49/100 transfer."""
from fractions import Fraction as F
from itertools import combinations,product
from math import ceil
a=F(49,100); s=F(11,100); G=F(51,100); eps=F(1,50000)
h=5*(a+s)/14; k=1-a+s
def env(r):return min(r-G,(3*r-1)/8,(11*r-4)/26)
def audit_shell(z,u,v):
    # At fixed occupancy p and union exponent E, frame lower bound
    # r>=1+z-a+E. Check all vertices before cubing or raising to 11.
    maxima=[None]*3
    for p,E in product([u,v],[0,(a-z)/2]):
        r=1+z-a+E
        erasures=(2*a-z-1)/2
        pruning=max(E+a-1,E+a-r)/2
        coincidence=p+E-r
        W=2*r+1-p; H=p+E
        circles=max((2+2*W+H)/3,(6+9*W+2*H)/11+3*eps,1+H,W)+E-2*r-1
        V=1+(a+z)/2; M=1+z; W=M+1-p
        ellipses=max((2*V+2*W+p)/3,(4*V+7*W+p)/8+2*eps,V+p,W)-M-1
        for j,cost in enumerate([max(erasures,pruning,coincidence),circles,ellipses]):
            maxima[j]=maxima[j] if maxima[j] is not None and maxima[j]>cost else cost
    assert max(maxima)<0
    print('raw shell losses',z,*maxima)
audit_shell(F(9,125),G,F(57,100))
audit_shell(F(49,200),F(57,100),F(3,4))
assert env(k)-h/2==F(1,2800) and env(F(49,50))-h==F(79,2800)
# Envelope constraints in variables (rho,e,nu). For rho>G enumerate the
# three possible active lower bounds on e separately; including a weaker
# extra branch outside its active segment can only enlarge feasible sets.
def cross(A,B):
    x,y,z=A; X,Y,Z=B
    r=x*Y-y*X
    if r:return ((z*Y-Z*y)/r,(x*Z-X*z)/r)
def slope_verts(sparse):
    t=s if sparse else F(0)
    mu=1+2*t; v=1+a-s+2*t
    target=2*(mu+1)-v
    cap=1+t
    points=set()
    # Variables rho and e, all triples are rational, including integers.
    common=[(-1,0,0),(1,0,F(49,50)),(0,-1,0),(0,1,h),(-1,1,0)]
    for branch in [(1,-1,G),(3,-8,1),(11,-26,4)]:
        rows=[tuple(map(F,b)) for b in common+[branch]]
        for r,q in combinations(rows,2):
            pt=cross(r,q)
            if pt and all(x*pt[0]+y*pt[1]<=z for x,y,z in rows):points.add(pt)
    # Unlike the theorem use the original envelope before pinning:
    # after a pin the frame exponent is at least rho-e and e'<=e/2.
    # If nu>=k, the pinned envelope would exceed h/2, already impossible.
    assert points
    def diffs(r,e):
        b=mu-r;b0=min(b,1+F(4,3)*s-r)
        nu=r-e
        return [nu+cost-target for cost in (mu+b,mu+2*(1+b0)/3,
            (2+2*mu+2*b+cap)/3,(10+19*mu+19*b+2*cap)/21+3*eps)]
    z=[max(t) for t in zip(*(diffs(*p) for p in points))]
    assert max(z)<0
    print('support vertices',len(points),'sparse',sparse,'losses',*z)
slope_verts(False);slope_verts(True)

def check(mode):
    def circle(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))
    def arc(i):
        t=F(i-20,7)
        u,v=circle(t)
        if mode=='line':return (3*t,4*t)
        if mode=='circle':return (u,v)
        if mode=='shear':return (3*u+v,u+4*v)
        if mode=='parabola':return (t*t-2*t,t*t+t)
        w=F(i+1,3)*(1 if mode=='hyper+' else -1)
        return (2*w+3/w+15,-w+5/w)
    P=[arc(i) for i in range(43)]
    Z=list(dict.fromkeys(P+[(F(i,2),F(j,2)) for i in range(-7,8) for j in (-2,0,2)]))
    def sq(x,y):return sum((a-b)**2 for a,b in zip(x,y))
    distances={sq(x,y) for x in Z for y in Z}
    rank={d:i for i,d in enumerate(sorted(distances))}
    n=len(P); groups=(2 if mode=='line' else 5)
    blocks=[list(range(j*n//groups,(j+1)*n//groups)) for j in range(groups)]
    # Override triangular masks only at the center of the circle.
    def excluded(i,j):return Z[j]!=(0,0) and j in [(i+u)%len(Z) for u in (0,6,13)]
    discarded=interior=const=cost=active=0
    for j,z in enumerate(Z):
        r=[rank[sq(z,x)] for x in P]
        ids=[w for w in blocks if all(r[p]<=r[q] for p,q in zip(w,w[1:])) or
                              all(r[p]>=r[q] for p,q in zip(w,w[1:]))]
        assert ids
        w=ids[j%len(ids)]
        l,h=w[0],w[-1]
        if excluded(l,j) or excluded(h,j):
            discarded+=1
            continue
        interior+=any(excluded(i,j) for i in w[1:-1])
        const+=r[l]==r[h]
        # Every bit of this mask is an actual cut with opposite tested bits
        # at the two **unexcluded** endpoints, hence active for their group.
        bits=((1<<r[l])-1)^((1<<r[h])-1)
        dis=bits.bit_count()
        local=0
        for i in w[:-2]:
            a,b,c=r[i:i+3]
            local+=max(a,b,c)-min(a,b,c)
        assert local<=2*dis
        cost+=local;active+=dis
    assert discarded<=2*groups*3 and interior>0 and (mode!='circle' or const>0)
    print(mode,'dropped',discarded,'masked inside',interior,'constant',const,'cost',cost,'2*cuts',2*active)
for mode in ['line','circle','shear','parabola','hyper+','hyper-']:check(mode)
print('PASS')
