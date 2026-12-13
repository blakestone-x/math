#!/usr/bin/env python3
"""Abstract target grids including vertices allowed to need external witnesses.
Use Python 3.10+ for int.bit_count. Finite nonproof diagnostics."""
from collections import Counter


def check(N,c):
    full=(1<<N)-1
    def rot(mask,k):
        return ((mask>>k)|(mask<<(N-k)))&full
    # Only subsets with vertex zero; rotate arbitrary subsets to include it.
    # An angular step is 12 ticks. Window endpoints use odd ticks.
    close=[(1<<(N//4+1))-1]
    quarter={rot(close[0],i) for i in range(N)}
    semi={rot((1<<(N//2+1))-1,i) for i in range(N)}
    windows=[]
    for offset in range(1,6*N,2):
        L=[(12*j-offset)%(12*N) for j in range(N)]
        a=sum(1<<j for j,x in enumerate(L) if x<4*N)
        b=sum(1<<j for j,x in enumerate(L) if 6*N<x<10*N)
        windows.append((a,b,L))
    for T in range(1,1<<N,2):
        m=T.bit_count()
        long=[k for k in range(N//6+1,N//2+1) if T&rot(T,k)]
        dense=max((q&T).bit_count() for q in quarter)
        g=max(len(long),(dense+1)//2)
        c["abstract targets"]+=1
        supported=0
        for k in long:
            supported|=T&(rot(T,k)|rot(T,N-k))
        if supported!=T: c["possibly needing external witnesses"]+=1
        assert max((s&T).bit_count() for s in semi)<=3*g
        assert m<=3*g+int(g%2==0)
        if m<3*g:
            continue
        c["boundary lists"]+=1
        high=0
        total=0
        for a,b,L in windows:
            ma,mb=(a&T).bit_count(),(b&T).bit_count()
            total+=ma+mb
            c["boundary rotations"]+=1
            if ma+mb<=2*g:
                continue
            high+=1
            if m==3*g: continue
            assert ma>0 and mb>0 and ma+mb==2*g+1
            A=sorted(L[j] for j in range(N) if (T&a)>>j&1)
            B=sorted(L[j] for j in range(N) if (T&b)>>j&1)
            H=sorted(set(y-x for x in A for y in B))
            assert len(H)==2*g and (N%2==1 or N//2 not in long)
            assert min(ma,mb)>1 and max(A[-1]-A[0],B[-1]-B[0])>2*N
            assert all(x+y==12*N for x,y in zip(H,reversed(H)))
            assert all(t-s==H[1]-H[0] for J in (A,B,H) for s,t in zip(J,J[1:]))
            c["rigid windows"]+=1
        assert total==2*N*m
        if m==3*g+1:
            assert high and N%m==0 and g%2==0
            assert T==sum(1<<j for j in range(0,N,N//m))
            c["forced grids"]+=1


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    c=Counter()
    for N in range(3,19):
        check(N,c)
    for k in sorted(c): print(k,c[k])
    for q in range(1,2001):
        M=6*q+1
        # 2 theta <= (2j+1) theta <= pi-2 theta. Equality at top.
        assert all(2<=2*j+1<=M-2 for j in range(q+1,3*q))
        assert 2*(3*q-1)+1==M-2 and 6<M and 3*q>2*q
    print("extra-point angular exclusions",2000)
    print("Finite angular diagnostics: PASS")
