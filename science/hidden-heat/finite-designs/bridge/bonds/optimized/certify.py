"""Rational verification for the two rectangular conductors. Use ordinary Python 3.10+."""
from fractions import Fraction as F
from math import comb, lcm
if not __debug__:
    raise RuntimeError("Assertions must be enabled")

P = 6
S = 10**10

def gram(p,i,j):
    if min(i,j)<0 or max(i,j)>p:
        return F(0)
    return F(comb(p,i)*comb(p,j),(2*p+1)*comb(2*p,i+j))

def stiffness(p,i,j):
    return p*p*(gram(p-1,i,j)+gram(p-1,i-1,j-1)
                -gram(p-1,i-1,j)-gram(p-1,i,j-1))

def tables():
    n=range(P+1)
    G,H=([[f(P,i,j) for j in n] for i in n] for f in (gram,stiffness))
    D=lcm(*(v.denominator for A in [G,H] for row in A for v in row))
    return D,*([ [int(v*D) for v in row] for row in A] for A in (G,H))

D,G,H=tables()

def matrix_product(A,B):
    C=list(zip(*B))
    return [[sum(a*b for a,b in zip(row,col)) for col in C] for row in A]

def energy(Z,dx,dy):
    def quadratic(A,B):
        T=matrix_product(matrix_product(A,Z),B)
        return sum(t*z for row1,row2 in zip(T,Z) for t,z in zip(row1,row2))
    return (quadratic(G,H)*dy/dx+quadratic(H,G)*dx/dy)/(D*S)**2


def convert(x,y,u,w):
    import numpy as np
    return [list(map(F,t)) for t in (x,y)] + [np.rint(z*S).astype(np.int64).tolist() for z in (u,w)]

def line(a,B):
    return F(sum(v*w*B[i][j] for i,v in enumerate(a) for j,w in enumerate(a)),D*S*S)

def integrate(pair,after,h,source=1):
    x,y,U,W=pair
    assert x==sorted(set(x)) and y==sorted(set(y))
    assert all(type(u) is F for u in x+y)
    assert x[:2]==[0,1] and {3,4}.issubset(x) and x[-1]==32
    assert y[0]==0 and {1,10,13,14}.issubset(y) and y[-2:]==[15,16]
    assert h in (0,10)
    for Z in [U,W]:
        assert len(Z)==len(y)-1 and all(len(r)==len(x)-1 for r in Z)
        for row in Z:
            for A in row:
                assert len(A)==P+1 and all(len(r)==P+1 for r in A)
                assert all(type(u) is int for r in A for u in r)
    def k(i,j):
        if x[i]<3:return 200 if y[j]<14 else 1
        if x[i]<4:return 200 if after and 10<=y[j]<13 else 1
        return 6 if y[j]<1 else 200
    mass=eu=eq=jump=flux=length=F(0)
    def edge(old,cur,w,v,join):
        nonlocal length,jump,flux
        u0,t0=old
        u1,t1=cur
        assert t0==t1
        if not join:
            assert u0==u1
            return
        length+=w
        jump+=w*line([a-b for a,b in zip(u0,u1)],G)
        flux+=line(t0,H)/w+w*v*v-2*v*F(t0[-1]-t0[0],S)
    def column(A,i):
        return [r[i] for r in A]
    for j,a in enumerate(y[:-1]):
        b=y[j+1]
        dy=b-a
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            z=k(i,j)
            B,C=U[j][i],W[j][i]
            if i:
                edge([column(Z[j][i-1],-1) for Z in [U,W]],
                     [column(B,0),column(C,0)],dy,0,k(i-1,j)!=z)
            else:
                assert not any(column(C,0))
            if i==len(x)-2:assert not any(column(C,-1))
            if j:
                edge([Z[j-1][i][-1] for Z in [U,W]],[B[0],C[0]],dx,source*(a-16),k(i,j-1)!=z)
            elif h:
                eu+=h*dx*line(B[0],G)
                eq+=line(C[0],H)/(dx*h)
            else:
                assert not any(B[0])
            if j==len(y)-2:assert not any(C[-1])
            mass+=dx*dy*sum(map(sum,B))/(S*(P+1)**2)
            eu+=z*energy(B,dx,dy)
            cross=dy*sum((row[-1]-row[0])*(a-16+dy*(l+1)/(P+2))
                         for l,row in enumerate(C))/(S*(P+1))
            const=dx*((b-16)**3-(a-16)**3)/3
            eq+=(energy(C,dx,dy)-2*source*cross+source**2*const)/z
    if h:eq+=F((16*source)**2*32,h)
    assert length==(57 if after else 61)
    return eu-2*source*mass+eq,jump,flux,eq

def high(pair):
    return F(max(t for r in pair[2] for B in r for row in B for t in row),S)
def low(pair,right=False):
    R=[[F(comb(i,j)*15**(i-j),16**i) if j<=i else F(0)
        for j in range(P+1)] for i in range(P+1)]
    B=pair[2][-1][0][::-1]
    if right:
        assert pair[0][-2:]==[20,32]
        B=[row[::-1] for row in pair[2][-1][-1][::-1]]
    T=matrix_product(matrix_product(R,B),list(zip(*R)))
    return min(map(min,T))/S

def diff(pair1,pair0):
    def minus(a,b):
        if type(a)==int:return a-b
        return [minus(i,j) for i,j in zip(a,b)]
    assert pair1[:2]==pair0[:2]
    return pair1[:2]+[minus(a,b) for a,b in zip(pair1[2:],pair0[2:])]

def gap(t,r):
    g,j,c,_=t
    if not r:
        assert not j
        return g
    return g+j/r+r*c

