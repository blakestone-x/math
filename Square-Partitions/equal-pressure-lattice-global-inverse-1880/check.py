"""Supplementary integer and rational checks of the equal-pressure inverse.

Lattice coordinates (u,v) mean (u+v/2, sqrt(3)*v/2).  The bounded
dual is enumerated directly by integer halfplanes, and all junctions
are solved from pairs of potential equalities. Tests include the first
collapsed facet on a deterministic ray from every tested open domain.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

V=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def mul(n,a):return n*a[0],n*a[1]
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def dot2(a,b):
    x,y=a
    return (2*x+y)*b[0]+(x+2*y)*b[1]
def r2(a):
    return dot2(a,a)//2
def cyclic(a):
    return zip(a[-1:]+a[:-1],a)

def polygon(s):
    walk=[]
    p=(0,0)
    for n,t in zip(s,V):
        for _ in range(n):
            walk.append(p)
            p=add(p,t)
    if p!=(0,0):return
    area=sum(det(a,b) for a,b in cyclic(walk))
    if area<=0:return
    m=len(walk)
    assert len(set(walk))==m
    def all_between(a):
        return all(det(sub(j,i),sub(a,i))>=0 for i,j in cyclic(walk))
    x,y=zip(*walk)
    sites={(u,v) for u in range(min(x),max(x)+1)
           for v in range(min(y),max(y)+1) if all_between((u,v))}
    boundary=set(walk)
    hidden=sites-boundary
    assert area==2*len(sites)-m-2
    edges=[]
    for a in sorted(sites):
        for h,e in enumerate(V[:3]):
            b=add(a,e)
            if b not in sites:continue
            c=add(a,V[h-1])
            d=add(a,V[h+1])
            if c not in sites or d not in sites:
                assert a in boundary and b in boundary
                assert (c in sites)!=(d in sites)
                c,d=(c if c in sites else d),None
            edges.append((a,b,c,d))
    assert len(edges)==3*len(sites)-m-3
    # outward supports of the exact polar about each hidden center
    polar={}
    for k in sorted(hidden):
        H=[max(det(t,sub(k,z)) for z in walk) for t in V]
        assert min(H)>0 and sum(H)==m
        S=sum(F(1,i*j) for i,j in cyclic(H))
        assert area*S>=27 and m*m*S>=216
        polar[k]=S
    return sites,hidden,edges,walk,polar

def observables(sites,hidden,edges,walk,T,v):
    # potentials D_i=1+v_i/T; store positions at scale 3T
    junctions={}
    def loc(a,b,c):
        key=tuple(sorted((a,b,c)))
        if key in junctions:return junctions[key]
        def equation(y):
            n=sub(y,a)
            return (dot2(n,V[0]),dot2(n,V[1])),3*((r2(y)-r2(a))*T+v[a]-v[y])
        u,U=equation(b)
        w,W=equation(c)
        h=det(u,w)
        assert abs(h)==3
        x,y=(U*w[1]-W*u[1])//h,(W*u[0]-U*w[0])//h
        assert x*u[0]+y*u[1]==U and x*w[0]+y*w[1]==W
        junctions[key]=(x,y)
        return x,y
    L={}
    areas={i:0 for i in sites}
    for a,b,c,d in edges:
        X=loc(a,b,c)
        if d is None:
            Y=mul(3*T,sub(add(a,b),c))
            e=2*T-v[c]
            if det(sub(b,a),sub(c,a))>0:X,Y=Y,X
        else:
            Y=loc(a,b,d)
            e=T+v[a]+v[b]-v[c]-v[d]
        assert e>=0
        assert dot2(sub(b,a),sub(Y,X))==0
        assert det(sub(b,a),sub(Y,X))==2*e
        L[a,b]=L[b,a]=e
        areas[a]+=det(X,Y)
        areas[b]+=det(Y,X)
    assert len(junctions)==2*len(sites)-len(walk)-2
    for i,a in enumerate(walk):
        b=walk[i-1]
        c=walk[(i+1)%len(walk)]
        j=V.index(sub(a,b))
        k=V.index(sub(c,a))
        assert (k-j)%6<=2
        X=mul(3*T,add(b,V[j-1]))
        Y=mul(3*T,add(a,V[k-1]))
        areas[a]+=det(X,Y)
    assert min(areas.values())>=0
    measures={}
    for a in hidden:
        neigh=[add(a,e) for e in V]
        perim=sum(L[a,k] for k in neigh)
        assert perim==6*T+sum(v[a]-v[k] for k in neigh)
        measures[a]=(2*areas[a],perim)
    return measures,L

def sqrtgap(W,Z):
    if W<=Z:return 0
    # enclose from below the positive-part square-root difference squared
    scale=1<<42
    m=isqrt(W*Z*scale*scale)
    return F(W+Z)-F(2*(m+(m*m!=W*Z*scale*scale)),scale)

def try_one(s):
    data=polygon(s)
    if not data:return None
    sites,H,edges,walk,polar=data
    v={(i,j):((i*13+j*7+i*j*3)%19-9 or 1) if (i,j) in H else 0
       for i,j in sites}
    if H:
        cut=[]
        for a,b,c,d in edges:
            f=v[c] if d is None else v[c]+v[d]-v[a]-v[b]
            if f>0:cut.append(F(2 if d is None else 1,f))
        beta=min(cut)
        T=2*beta.denominator
    else:
        beta=F(0)
        T=2
    prev={a:0 for a in sites}
    A,L=observables(sites,H,edges,walk,T,prev)
    assert min(L.values())>0
    for j in (1,2):
        cur={a:j*beta.numerator*v[a] for a in sites}
        B,M=observables(sites,H,edges,walk,T,cur)
        if H:assert (min(M.values())==0)==(j==2)
        for a in H:
            rhs=6*sum((L[a,b]+M[a,b])*(cur[a]-cur[b])
                      for b in (add(a,t) for t in V))
            assert B[a][0]-A[a][0]==rhs
        for i,X,Y in ((1,A,B),(-1,B,A)):
            top=max(i*cur[a] for a in sites)
            if top<=0:continue
            # Take the worse measurement at each site, covering every mix.
            rhs=sum(min(sqrtgap(Y[a][0],X[a][0]),max(0,Y[a][1]-X[a][1])**2)
                    for a in H)
            for a in H:
                if i*cur[a]==top:
                    assert rhs>=6*top*top*polar[a]
    return len(sites),len(H),len(edges),sum(bool(q) for q in s)

rows=[]
for s in product(range(5),repeat=6):
    f=try_one(s)
    if f:rows.append(f)
for s in ((5,)*6,(10,)*6,(18,)*6,(4,24,2,4,24,2),(24,0,24,0,24,0)):
    rows.append(try_one(s))
print("polygon direction lists",len(rows),"corner counts",sorted({f[3] for f in rows}))
print("with hidden sites",sum(x[1]>0 for x in rows))
print("sites",sum(x[0] for x in rows),"hidden",sum(x[1] for x in rows))
print("signed edge evaluations",3*sum(x[2] for x in rows))
print("all mixed-measurement inverse tests passed including collapsed facets")
