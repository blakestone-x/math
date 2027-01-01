"""Numerical sanity checks via polygon intersections and edge integrals.
Examples only. The bounds for all bodies use symmetric.py instead.
"""
from math import cos, sin, sqrt, pi, fsum
from random import Random
K=3.831712243963648
rng=Random(20270101)

def polygon(N,angles,weights):
    alpha=pi/N
    # The reciprocal radial profile is a sum of support functions, each
    # linear in the unit normal between consecutive breakpoints.
    points=[]
    for i in range(N):
        for v in sorted(angles):
            phi=(2*pi*i+v)/N
            g=fsum(w*cos(((v-t)/N)%(2*alpha)-alpha) for w,t in zip(weights,angles))
            points.append((cos(phi)/g,sin(phi)/g))
    area=fsum(x*v-y*u for (x,y),(u,v) in zip(points,points[1:]+points[:1]))/2
    r=sqrt(pi/area)
    return [(x*r,y*r) for x,y in points]

def test(points,phi):
    a,b=cos(phi),sin(phi)
    def edge(p,q):
        x,y=p
        u,v=q
        dot=K*(a*(x+u)+b*(y+v))/2
        h=K*(a*(u-x)+b*(v-y))/2
        return (a*(v-y)-b*(u-x))*sin(dot)*(sin(h)/h if h else 1)
    return fsum(edge(p,q) for p,q in zip(points,points[1:]+points[:1]))/(pi*K)

def check(N):
    tested=0
    for n in [1]+list(range(2,14))*2:
        angles=[rng.uniform(0,2*pi) for _ in range(n)]
        weights=[rng.uniform(.1,1) for _ in range(n)]
        weights=[t/sum(weights) for t in weights]
        points=polygon(N,angles,weights)
        if N==12:
            val=fsum(w*test(points,(t+pi)/N) for w,t in zip(weights,angles))
            delta=1-abs(sum(w*complex(cos(t),sin(t)) for w,t in zip(weights,angles)))**2
            assert val+2.1e-7*delta<1e-13
            if n==1:assert abs(val)<1e-13
        else:
            val=min(test(points,2*pi*j/(64*N)) for j in range(64))
            assert val<0
        tested+=1
    return tested

if __name__=='__main__':
    if not __debug__:raise SystemExit("Assertions required")
    for N in (8,10,12,14,16,18,20,32):
        print(N,check(N),"geometry checks passed")
