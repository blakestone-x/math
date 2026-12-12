#!/usr/bin/env python3
"""Independent exact diagnostics; not a formal proof or asymptotic verification."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import combinations,permutations,product
from math import comb

if not __debug__: raise RuntimeError("Do not disable assertions.")

def sgn(z):
    return (z>0)-(z<0)

def diff(a,b):
    return a[0]-b[0],a[1]-b[1]

def norm(a):
    return a[0]*a[0]+a[1]*a[1]

def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]

def det(a,b):
    return a[0]*b[1]-a[1]*b[0]

def dist(a,b):
    return norm(diff(a,b))

def order(A,U,V):
    # Sign of A-sqrt(U)+sqrt(V) for nonnegative rational U,V.
    if A<0: return -order(-A,V,U)
    if not A: return sgn(V-U)
    r=U-V-A*A
    return 1 if r<0 else sgn(4*A*A*V-r*r)

def semicircles():
    # Unit threshold; many exact ties at x=0, repeated horizontal centers.
    T=[]
    for j in range(-4,5):
        t=F(j,200)
        for v in (-1,0,1):
            T.append((2*t/(1+t*t),(1-t*t)/(1+t*t)+F(v,1000)))
    prev=None
    swaps=Counter()
    tests=ties=0
    for u in [F(j,400) for j in range(-20,21)]:
        U=[1-(u-x)**2 for x,y in T]
        assert min(U)>0
        def cmp(i,j):
            a,b=T[i],T[j]
            return -order(a[1]-b[1],U[i],U[j]) or sgn(a[0]-b[0])
        row=sorted(range(len(T)),key=cmp_to_key(cmp))
        assert all(cmp(i,j)<0 for i,j in combinations(row,2))
        ties+=sum(not order(T[i][1]-T[j][1],U[i],U[j]) for i,j in combinations(row,2))
        if prev is not None:
            for i,j in combinations(row,2):
                if prev[i]>prev[j]: swaps[tuple(sorted((i,j)))]+=1
        prev={j:i for i,j in enumerate(row)}
        for k in range(-12,13):
            v=F(k,1000)
            arcs=[order(T[j][1]-v,U[j],F(0))>=0 for j in row]
            adj=[dist((u,v),T[j])>=1 for j in row]
            assert arcs==adj==sorted(adj,reverse=True)
            assert all(10*abs(T[j][0]-u)<T[j][1]-v for j in row)
            tests+=len(T)
    assert ties>=3*comb(9,2) and max(swaps.values())<=1
    print("Semicircle threshold/rank tests:",tests,"tied comparisons:",ties)

def sweep():
    # Every reduced adjacent-swap route from a permutation to its reversal
    # on five wires. Test every first-restart depth allowed by 2a<=d.
    n=5
    def routes(p):
        if p==tuple(reversed(range(n))):
            yield [p]
        for k in range(n-1):
            if p[k]<p[k+1]:
                q=p[:k]+(p[k+1],p[k])+p[k+2:]
                for r in routes(q): yield [p]+r
    count=samples=0
    for route in routes(tuple(range(n))):
        count+=1
        for mask in range(1,1<<n):
            seq=[next(i for i in p if mask>>i&1) for p in route]
            assert sum(x!=y for x,y in zip(seq,seq[1:]))<mask.bit_count()
            samples+=1
        for d in range(2,n+1):
            shallow=sum(x[:d]!=y[:d] for x,y in zip(route,route[1:]))
            assert shallow<=4*n*d
            for a in range(1,d//2+1):
                marks=set(route[0][:d-a]); common=set(marks)
                left=exits=0
                for x,y in zip(route,route[1:]):
                    if x[:d]!=y[:d]: left+=1
                    new=common.intersection(y[:d])
                    if len(marks)-len(new)>=a:
                        assert left>=a*a
                        marks=set(y[:d-a]);common=set(marks)
                        left=0;exits+=1
                    else:
                        common=new
                    assert len(common)>=d-2*a+1
                assert exits*a*a<=shallow
    print("Reduced five-wire sweeps:",count,"sampled-subset paths:",samples)

def packing():
    sites=list(product(range(4),range(4)))
    coords=[(p,q) for p in [(0,0),(3,0),(0,3),(3,3),(2,1)] for q in [3,11]]
    W=sorted(set(tuple(int(2*dist(z,p)<q) for p,q in coords) for z in sites))
    N=len(coords);h=len(W);delta=min(sum(a!=b for a,b in zip(v,w)) for v,w in combinations(W,2))
    assert delta>0
    total=ev=0
    for S in product(range(N),repeat=4):
        weights=Counter(tuple(w[i] for i in S) for w in W)
        assert len(weights)<=14
        mass=sum(min(c,weights.get(u[:j]+(1,)+u[j+1:],0)) for u,c in weights.items() for j in range(4) if u[j]==0)
        assert mass<=3*h
        bypos=0
        for j in range(4):
            groups=defaultdict(lambda:[0,0])
            for v,c in weights.items(): groups[v[:j]+v[j+1:]][v[j]]+=c
            bypos+=sum(min(z) for z in groups.values())
            # Sum the conditional lower bound after multiplying by 2N.
            ev+=delta*(h-len(groups))
        assert bypos==mass
        total+=mass*2*N
    assert total>=ev
    print("With-replacement four-coordinate samples:",N**4,"distinct disk words:",h)

def triples():
    A=list(product(range(4),range(3)))
    def right(t):
        a,b,c=sorted(dist(p,q) for p,q in combinations(t,2))
        return a+b==c
    groups=0
    for T in combinations(A,5):
        assert any(not right(t) for t in combinations(T,3));groups+=1
    cases=ordinary=exceptional=0
    for p,u,v in permutations(A,3):
        targets=list(set(A)-{p,u,v})
        C=[(dist(p,y),dist(u,y),dist(v,y)) for y in targets]
        if det(diff(u,p),diff(v,p)):
            assert len(C)==len(set(C))
            assert 10*sum(not right(t) for t in combinations(targets,3))>=comb(len(targets),3)
            cases+=1
        else:
            assert max(Counter(C).values())<=2
            a=dist(p,u)
            ratio=F(dot(diff(v,p),diff(u,p)),a)
            for y,z in permutations(targets,2):
                # y may be on the designated line; z serves as the test point.
                dy=(dist(y,u)-dist(y,p),dist(y,v)-dist(y,p))
                dz=(dist(z,u)-dist(z,p),dist(z,v)-dist(z,p))
                if dy[0]==dz[0]:
                    assert dy[1]==dz[1] and dot(diff(y,z),diff(u,p))==0
                    exceptional+=1
                else:
                    r=F(dy[1]-dz[1],dy[0]-dz[0])
                    assert r==ratio and r not in (0,1)
                    assert (dy[1]-r*dy[0])/(r*(r-1))==a
                    ordinary+=1
    print("Five-point sets:",groups,"noncollinear bases:",cases,"collinear extractions:",ordinary,"same-line cases:",exceptional)

def scale_tail():
    tests=0
    for i in range(100):
        d=F(i,7)
        for j in range(1,33):
            s=F(j,5)
            k=d//s
            assert max(0,(k-1)*s)<=max(0,d-s) and d+s<(k+2)*s
            tests+=1
    # Bound the singleton tail directly for dyadic J and binary cutoffs.
    for a in range(1,40):
        J=2**a
        for start in [1,J,J**2,2*J**2]:
            d=start;cost=F()
            while d<=J**2:
                cost+=2;d*=2
            cost+=F(4*J**2,d) # all remaining scales, arbitrarily large n
            assert cost<=4*a+6
    print("Half-open envelopes:",tests,"singleton infinite-tail samples:",39*4)

def add(a,b):
    return a[0]+b[0],a[1]+b[1]

def mul(a,b):
    return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]

def conj(a):
    return a[0],-a[1]

def div(a,b):
    d=norm(b);v=mul(a,conj(b))
    return (F(v[0],d),F(v[1],d))

def layer_frames(P,A,layers):
    one=(1,0)
    m=len(P);J=max(layers.values())+1
    assert all(norm(A[i])==1 for i in P)
    def im(i,z): return mul(A[i],diff(z,i))
    def inv(i,z): return add(i,mul(conj(A[i]),z))
    # Whole normalized supports (all raw P points).
    D={i:{im(i,z) for z in P} for i in P}
    T=F(len(set.union(*D.values())),m)
    Nzk={(z,k):sum(im(i,z) in D[k] for i in P) for z,k in product(P,repeat=2)}
    S=sum(t*t for t in Nzk.values())
    assert S>=m**4/(256*T**2)
    rc=Counter(diff(i,j) for i,j in product(P,repeat=2))
    assert sum(t*t for t in rc.values())<=3*J*J*m*m
    centers=Counter()
    translation=rotation=diagonal=0
    for i,j in product(P,repeat=2):
        B=mul(A[i],conj(A[j]))
        offset=im(i,j)
        if B==one:
            trans=sum(rc[mul(conj(A[k]),offset)] for k in P)
            translation+=trans
            if i==j: diagonal+=trans
            continue
        w=div(offset,diff(one,B))
        assert w!=(0,0) and inv(i,w)==inv(j,w)
        centers[w]+=1
        parts={}
        for k in P:
            cells=[set() for _ in range(J)]
            for z in P:
                y=inv(k,im(i,inv(j,im(k,z))))
                if y in P:
                    assert y==add(inv(k,w),mul(B,diff(z,inv(k,w))))
                    cells[layers[y]].add(z)
            parts[k]=cells
        Z=sum(len(f) for cells in parts.values() for f in cells)
        pairmass=0
        f=max(Counter(inv(k,w) for k in P).values())
        for k,l in product(P,repeat=2):
            for x,y in zip(parts[k],parts[l]):
                if inv(k,w)!=inv(l,w): assert len(x&y)<=2
                else: assert x==y
                pairmass+=len(x&y)
        assert Z*Z<=m*J*pairmass and pairmass<=f*Z+2*J*m*m
        rotation+=Z
    assert diagonal==m**3 and translation<=3*J*J*m**3
    assert S<=translation+rotation
    W=0;fmax=0;total=0
    large=[]
    for w,val in centers.items():
        classes=defaultdict(set)
        for k in P: classes[inv(k,w)].add(k)
        E=sum(len(q)*(len(q)-1) for q in classes.values())
        assert E==val
        f=max(map(len,classes.values()))
        fmax=max(fmax,f)
        total+=f*E
        for v,U in classes.items():
            assert all(dist(i,v)==norm(w) for i in U)
            if len(U)**2>4*m:
                W+=len(U);large.append(U)
    assert all(len(x&y)<=1 for x,y in combinations(large,2))
    assert W<=2*m
    assert max(0,total-2*m*fmax**2)**2<=36*m**5
    print("Frames: m=%d J=%d S=%d translation cap count=%d rotation cap count=%d max fiber=%d heavy mass=%d"%
          (m,J,S,translation,rotation,fmax,W))

def frames():
    P=list(product(range(3),repeat=2))
    layers={p:(p[0]==1)+(p[1]==1) for p in P}
    for n in range(1,1<<len(P)):
        U=[x for i,x in enumerate(P) if n>>i&1]
        c=Counter(diff(x,y) for x,y in product(U,repeat=2))
        J=len({layers[z] for z in U})
        assert sum(t*t for t in c.values())<=3*J*J*len(U)**2
    print("Additive energy: all",2**len(P)-1,"nonempty 3x3 lattice subsets")
    quarter=[(1,0),(0,1),(-1,0),(0,-1)]
    layer_frames(P,{p:quarter[0] for p in P},layers)
    layer_frames(P,{p:quarter[(p[0]+2*p[1])%4] for p in P},layers)
    # Rational unit circle, all inverse frames concur at w=(1,0).
    C=[(F(1-k*k,1+k*k),F(2*k,1+k*k)) for k in range(-3,4)]
    layer_frames(C,{z:(-z[0],z[1]) for z in C},{z:0 for z in C})

def powers():
    # Exponents of J, log J, log log J.
    def plus(*args): return tuple(map(sum,zip(*args)))
    def times(x,n): return tuple(n*y for y in x)
    R1=(3,0,3);R2=(1,0,1);b=(1,2,0);q=(0,2,1)
    T=plus(R1,b,times(q,2)); E=plus(R2,times(b,2),times(q,3))
    assert T==(4,6,5) and E==(3,10,4) and E<T
    requirement=plus((2,0,0),times(T,4),q)
    circle=times(plus((F(1,2),0,0),q,T),6)
    assert requirement==(18,26,21) and circle==(27,48,36)
    assert requirement<circle<(27,54,0)
    print("Requirements (J,L,M):",requirement,tuple(map(int,circle)),"both o(J^27 L^54)")

if __name__=="__main__":
    semicircles()
    sweep()
    packing()
    triples()
    scale_tail()
    frames()
    powers()
