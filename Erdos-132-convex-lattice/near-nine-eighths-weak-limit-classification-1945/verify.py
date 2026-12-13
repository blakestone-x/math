#!/usr/bin/env python3
"""Finite exact tests for the paired-arc construction, Python 3.9+.

The first test constructs genuinely nonconcentric circular windows:
it closes the moment using piecewise constant controls and then tests
all chord types in Q(sqrt(W)). The second tests the projection formula
on rational weighted nodes, not a quadrature proof of its continuous
version. Component tests use exact triangular-lattice incidences.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations,product


def add(u,v):return u[0]+v[0],u[1]+v[1]
def sub(u,v):return u[0]-v[0],u[1]-v[1]
def scale(k,u):return k*u[0],k*u[1]
def dot(u,v):return u[0]*v[0]+u[1]*v[1]
def det(u,v):return u[0]*v[1]-u[1]*v[0]
def mul(u,v):return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]
def slope(t):return (1-t*t)/(1+t*t),2*t/(1+t*t)
zero=(F(0),F(0))


def arcs(g,mode):
    # Angular cell edges from 0 to pi, parameterized twice on
    # the first two quadrants. Every other interval is a window.
    edges=[slope(F(i,g)) for i in range(g+1)]
    edges+= [(-u[0],u[1]) for u in edges[-2::-1]]
    assert all(dot(x,x)==1 for x in edges)
    assert all(det(x,y)>0 for x,y in zip(edges,edges[1:]))
    D=[sub(edges[2*i+1],edges[2*i]) for i in range(g)]
    # Pick the derivative w of the center curve in tangent coordinates
    # on each intervening gap. Solve last two independent moments,
    # then shrink the whole control into [-1/3,1/3].
    w=[F(((mode+1)*(i+3))%7-3) for i in range(g)]
    w[0]=w[-1]=F(0)
    target=zero
    for z,v in zip(w,D):
        target=sub(target,scale(z,v))
    w[0]=det(target,D[-1])/det(D[0],D[-1])
    w[-1]=det(D[0],target)/det(D[0],D[-1])
    normal=3*max(map(abs,w))
    centers=[]
    b=zero
    for i in range(g):
        b=add(b,scale(w[i]/normal,D[i]))
        centers.append(b)
    assert b==zero and len(set(centers))>1
    # b'=w f, f=e'; across the second half-turn the centers repeat.
    return [(centers[i],edges[2*i+1],edges[2*i+2]) for i in range(g)]


def chords():
    tests=pairs=extended=0
    for g,mode in product((4,5,7),(0,1,2)):
        V=arcs(g,mode)
        k=1000+123*mode
        h=slope(F(1,k))
        rotation=mul(h,h) # exact angle omega=4 atan(1/k)
        c,s=rotation
        D=1/(2*c-1)
        R=D/(2*h[0])
        W=1-R*R*s*s
        assert W>0
        def sign(a,b): # a+b sqrt(W)
            if not b:return (a>0)-(a<0)
            if not a or a*b>0:return (b>0)-(b<0)
            t=a*a-W*b*b
            return ((t>0)-(t<0))*((a>0)-(a<0))
        def compare(x,y):return sign(x[0]-y[0],x[1]-y[1])
        def distance(u,v):
            r=sub(u[0],v[0])
            t=sub(u[1],v[1])
            return dot(r,r)+W*dot(t,t),2*dot(t,r)
        m2=R**2*(1+c)**2+W,-2*R*(1+c)
        assert sign(R*(1+c),-1)>0 and sign(F(1,2)+R*c,-1)>0
        diameter=D*D,F(0)
        unit=F(1),F(0)
        sites=[]
        a=0
        for i,(b,x,y) in enumerate(V):
            z=scale(2*R,b)
            f=2+(i+mode)%3
            for j in range(2*f):
                assert det(x,y)>0
                p=scale((-1)**j,x)
                sites.append((add(z,scale(R,p)),zero,"A",i))
                sites.append((sub(z,scale(R*c,p)),p,"B",i))
                x=mul(rotation,x)
                a+=1
        # Two isolated sites near the interior, with rational positions.
        sites.extend(((zero,zero,"U",-1),((F(1,50),F(0)),zero,"U",-2)))
        counts=Counter()
        active=set()
        contacts=set()
        for i,j in combinations(range(len(sites)),2):
            u,v=sites[i],sites[j]
            q=distance(u,v)
            assert compare(q,m2)>=0
            if u[3]!=v[3]:
                assert compare(q,unit)<0 and compare(q,m2)>0
                extended+=1
            if compare(q,unit)>0:
                assert compare(q,diameter)==0
                active.update((i,j))
                counts["D"]+=1
            if compare(q,unit)==0:
                contacts.update((i,j))
                counts["unit"]+=1
            if compare(q,m2)==0:
                counts["m"]+=1
            pairs+=1
        assert active=={i for i,x in enumerate(sites) if x[2]=="A"}
        assert contacts-active=={i for i,x in enumerate(sites) if x[2]=="B"}
        assert counts=={"D":a-g,"unit":3*a-5*g,"m":a}
        tests+=1
    return tests,pairs,extended


def projection():
    # Finite analogue of (7). Here E indexes the retained gap nodes;
    # values at the omitted window nodes are zero. Nonuniform masses.
    tests=0
    for n,r,m in product(range(5,16),range(2,6),range(1,10)):
        nodes=[slope(F(i,n)) for i in range(-n,n+1)]
        W=[F(0) if (i+m)%r==0 else F(1+(i*i+m)%5,7) for i in range(len(nodes))]
        z=[F((i*m+2)%13-6,96) if W[i] else F(0) for i in range(len(nodes))]
        def moment(q):
            v=zero
            for w,x,a in zip(W,nodes,q):v=add(v,scale(w*a,x))
            return v
        a=moment([x for x,y in nodes])
        b=moment([y for x,y in nodes])
        v=moment(z)
        d=det(a,b)
        assert d>0
        t=det(v,b)/d,det(a,v)/d
        u=[y-dot(x,t) if w else y for y,x,w in zip(z,nodes,W)]
        assert max(map(abs,u))<F(1,2)
        assert moment(u)==zero
        assert all(w or not y for w,y in zip(W,u))
        tests+=1
    return tests


def components():
    # Every subset of a four by four triangular grid, including holes.
    T=list(product(range(4),repeat=2))
    def adjacent(u,v):
        i,j=sub(u,v)
        return i*i+i*j+j*j==1
    neighbors=[sum(1<<i for i,x in enumerate(T) if adjacent(x,y)) for y in T]
    totals=0
    for mask in range(1,1<<len(T)):
        remaining=mask
        while remaining:
            frontier=remaining&-remaining
            double=s=0
            while frontier:
                bit=frontier&-frontier
                remaining^=bit
                frontier^=bit
                n=neighbors[bit.bit_length()-1]
                frontier|=n&remaining
                double+=bin(n&mask).count("1")
                s+=1
            assert double%2==0 and 6*s>double
            assert (6*s-double)**2>=4*s
            totals+=1
    return (1<<len(T))-1,totals


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("nonconcentric systems / all pairs / cross-window and extra pairs:",chords())
    print("rational projection systems:",projection())
    print("induced masks / component deficits:",components())
    print("Finite exact diagnostics: PASS")
