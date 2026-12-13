#!/usr/bin/env python3
"""Independent checks: exact rational unit vectors and joint charges."""
from fractions import Fraction as F
from itertools import product,combinations


def vec(j):
    # angle = 2 arctan(j/25)
    return (625-j*j,50*j,625+j*j)


def dot(u,v):
    return F(u[0]*v[0]+u[1]*v[1],u[2]*v[2])


def transfer():
    vals={j:vec(j) for j in range(-24,25)}
    dots={(a,b):dot(vals[a],vals[b]) for a,b in product(vals,repeat=2)}
    signs={-1:[],1:[]}
    tested=double=0
    for h in range(-10,11):
        if h==0:continue
        # w corresponds to -h. It lies strictly in the 45 degree cone.
        assert vals[-h][0]>abs(vals[-h][1])
        for a in vals:
            if dots[-h,a]>=0:continue
            assert a*h>0
            T=[b for b in vals if dots[-h,a]+dots[-h,b]<0]
            assert all(b*h>0 for b in T)
            assert not any(max(dots[x,y],dots[y,z],dots[x,z])<=F(1,2)
                           for x,y,z in combinations(T,3))
            signs[1 if h>0 else -1].append((a,set(T)))
            tested+=len(T)
    for grp in signs.values():
        assert all(dots[a,b]>F(1,2) for (a,_),(b,_) in combinations(grp,2))
    for (a,S),(b,T) in product(*signs.values()):
        if dots[a,b]<=F(1,2):
            assert not S&T
            double+=1
    return tested,double


def hexagon(k):
    return 1+3*k*(k+1),6*k+3


def balance():
    N=0
    for a,q,L,r0 in product(range(3),repeat=4):
        v=19; A=v+a+2*q; B=v+r0+2*q
        for b in range(5):
            # b attached non-marked sites; r0 off-tree non-marked.
            r=r0+b
            for ed in range(max(1,b)):
                C=3*b-2*ed
                for i,j,k in product(range(3),repeat=3):
                    ni,di=hexagon(i); nb,db=hexagon(j); nu,du=hexagon(k)
                    for t in {0,min(C,db)}:
                        # Give the unselected components du additional
                        # contacts, exhausting their entire budget.
                        M=A+L+ed+r0+(3*ni-di)+(3*nb-db+t)+(3*nu-du+du)
                        n=A+B+b+ni+nb+nu
                        unit=A+B+b-L+q+v
                        assert 9*n-5*unit-3*M>=3*di+db
                        N+=1
    return N


if __name__=="__main__":
    if not __debug__:raise RuntimeError()
    print("rational outgoing tests / admissible opposite doubles:",transfer())
    print("selected/unselected joint contact ledgers:",balance())
