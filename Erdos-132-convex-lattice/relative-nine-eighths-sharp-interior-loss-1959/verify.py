"""Finite diagnostics for the relative-gap second-order proof.
Python 3.9+, no floating-point geometry. Not an exhaustive proof.
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt


def tilts():
    # Signed tenths of a degree; test by exact order of cosines in [0,pi].
    # Subsample every ten ticks in the two step angles.
    tests=0
    for xi in range(1,450,5):
        for e in range(900-xi,900,10):
            for z in range(-899,900,10):
                if abs(z+xi)<1800-(e+xi):
                    continue
                assert 0<900-2*xi<=z<900
                assert -900<-z<=-900+2*xi<0
                tests+=1
        assert xi<600 and 2*xi<2*600
    return tests


def normal_margins():
    # Uniform choices valid eventually for every fixed k.
    sigma=Q(1,4000)
    assert 1-sigma**2>Q(99,100)**2
    assert (Q(1,2)+sigma)/Q(99,100)<Q(52,100)
    assert Q(1,2)/Q(99,100)<Q(51,100)
    divisor=1-2*sigma-Q(52,100)
    assert 1/divisor<3 and Q(51,100)/divisor<2
    # p/m in [3/2,3], D<=1.01 and km<=.001.
    assert Q(3,2)/(2*Q(101,100))>Q(1,1000)/(1-sigma**2/2)
    assert Q(9,1000)<Q(3,4) and Q(20,1000)<Q(3,4)
    x=Q(6,5)
    assert 2*(x/2-(x/2)**3/6)>Q(1011,1000)
    assert 1-x*x/2+x**4/24-x**6/720>Q(1,3)
    return "PASS"


def trees():
    # Prufer code; arbitrary well-separated marked subsets. Exceptional
    # marks have already been set aside in this part of the argument.
    total=multi=0
    for n in range(2,8):
        for code in product(range(n),repeat=n-2):
            deg=[1+code.count(i) for i in range(n)]
            adj=[[] for _ in range(n)]
            def add(i,j):
                adj[i].append(j);adj[j].append(i)
                deg[i]-=1;deg[j]-=1
            for j in code:
                add(deg.index(1),j)
            add(*[i for i in range(n) if deg[i]])
            dist=[]
            for i in range(n):
                row=[n+1]*n
                row[i]=0
                q=[i]
                for u in q:
                    for v in adj[u]:
                        if row[v]==n+1:
                            row[v]=row[u]+1
                            q.append(v)
                dist.append(row)
            def pack(T,start):
                nonlocal total,multi
                total+=1
                if len(T)>1:
                    multi+=1
                    balls=[{i for i in range(n) if dist[i][j]<=1} for j in T]
                    assert all(len(b)>=2 for b in balls)
                    assert len(set().union(*balls))==sum(map(len,balls))
                    assert len(T)<=n-len(T)
                for j in range(start,n):
                    if all(dist[i][j]>4 for i in T):pack(T+[j],j+1)
            pack([],0)
    return total,multi


def charge():
    # Even when BB trees are long and most selected contacts live on
    # unmarked points, (4) and Harborth can be imposed simultaneously.
    count=0
    for b in range(81):
        for e in range(b+1):
            C=3*b-2*e
            for D in range(5*b+6):
                assert 4*b-3*e+3*max(0,D-C)>=D
                count+=1
    # Exact expansion into alpha, q, r, L and e_B; test formal values.
    for alpha,q,r,L,v,e,u,i,j in product(range(3),repeat=9):
        a=v+2*q+alpha
        b=v+2*q+r
        N=a+b-L+q+v
        M=a+L+e+3*u-i-j
        assert 9*(a+b+u)-5*N-3*M==alpha+5*q+4*r+2*L-3*e+3*i+3*j
    return count


def patches():
    # Measure every shell prefix, updating the contacts from the
    # actual lattice neighbors. The integer norm is x^2+xy+y^2.
    steps=[(0,-1),(-1,0),(-1,1),(0,1),(1,0),(1,-1)]
    assert all(x*x+x*y+y*y==1 for x,y in steps)
    S={(0,0)}
    E=[0,0]
    for k in range(1,122):
        x,y=k,0
        for dx,dy in steps:
            for _ in range(k):
                assert max(abs(x),abs(y),abs(x+y))==k and (x,y) not in S
                E.append(E[-1]+sum((x+a,y+b) in S for a,b in steps))
                S.add((x,y))
                x+=dx;y+=dy
                n=len(S);loss=3*n-E[-1]
                assert loss>=0 and loss*loss>=12*n-3
                assert loss<=isqrt(12*n)+7
        assert (x,y)==(k,0)
        assert len(S)==1+3*k*(k+1) and 3*len(S)-E[-1]==6*k+3
    return E


def balances(E):
    # Weights q^2/sum(q^2) with rational square-root sum H.
    tests=0
    for qs in ((1,),(3,4),(1,2,2),(1,2,4,10)):
        squares=sum(q*q for q in qs)
        assert isqrt(squares)**2==squares
        H=Q(sum(qs),isqrt(squares))
        for n in range(1000,90001,271):
            m=isqrt(3*n)*H
            a=2*((3*n-m+8)//16)
            u=n-2*a
            sizes=[u*q*q//squares for q in qs]
            for i in range(u-sum(sizes)):sizes[i]+=1
            assert sum(sizes)==u and min(sizes)>0
            assert max(sizes)<len(E)
            N=3*a-5*len(qs)
            M=a+sum(E[size] for size in sizes)
            assert abs(Q(9*n,8)-Q(3,8)*m-min(N,M))<=20*len(qs)+10
            tests+=1
    return tests


if __name__=='__main__':
    if not __debug__: raise RuntimeError("assertions required")
    print("oriented adjacent steps:",tilts())
    print("local separation constants:",normal_margins())
    print("marked tree profiles / multiple marks:",trees())
    print("contact debit profiles:",charge())
    E=patches()
    print("triangular-lattice patch prefixes:",len(E)-1)
    print("balanced finite atom allocations:",balances(E))
