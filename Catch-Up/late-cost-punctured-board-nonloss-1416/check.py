"""Independent integer arithmetic, additive and reachable-state checks."""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt

lam=Q(119,278)
assert lam/(1-lam)==Q(119,159)
assert 1/(1-lam)==Q(278,159)
assert Q(159*5,278)+1<4
assert 1+Q(159*17,278)<11 and 2+Q(159*22,278)<15


def suffix():
    tests=0
    for G in range(501):
        for F in range(1,101):
            q=79*G+188*F
            b=G+2*q
            K=b//2+F
            E=K-q
            L=q-(6*b+3*F-4*K+8)//9+1
            assert L>0 and 9*L>=q-6*G-3*F+4*E
            n=max(0,L-(3*(E+F))//2+1)
            assert 7*n>4*G-2*E+2*F-1+6*L
            assert 4*q>313*G+752*F-288
            tests+=1
    print('critical suffix checks',tests)


def additive():
    # Strongest abstract case for a fixed survivor set: no allowance
    # beyond actual additive exceptions and survivors above 2K/3.
    cases=equal=0
    for K in range(1,17):
        for mask in range(1<<K):
            P={j for j in range(1,K+1) if mask>>(j-1)&1}
            F=1+len({p+z for p in P for z in P if p+z<=K and p+z not in P})
            E=sum(3*p>2*K for p in P)
            a=sum(3*p<=K for p in P)
            b=sum(3*p>K and 2*p<=K for p in P)
            assert a<=E+F-1 and 2*b<=E+F
            cases+=1
            equal+=a+b>0 and a+b==3*(E+F)//2-1
    print('abstract survivor tests and positive floor equalities',cases,equal)


def prices():
    cases=[0,0,0]
    for b in [*range(401),10001,50000]:
        for g in sorted({0,b//5,min(b,b//5+1),b//2,b}):
            for l in [0,1,5,b]:
                F=1+l+2*g
                x=(119*b+158)//159+5*(l+g)+7
                K=b//2+F
                assert 278*x>=119*(x+b)+159*(5*(l+g)+7)
                assert 2*x>b+2*F
                for s in range(b+1):
                    t=x+s
                    if t<=2*x-2*l-3:
                        j=(t-1)//2-l
                        assert j<t-j<x
                        if 5*g<=b:
                            assert 2*j>min(b+2*F,2*s+4*F)
                            cases[0]+=1
                        else:
                            assert j>min(b,2*s+F)
                            cases[1]+=1
                    else:
                        A=t-2*x+2*l+5
                        B=min(x-1,t-2*K-2*l-5)
                        assert A>=3 and B>b-s-1
                        assert 159*(B-A+1-l-g-F)>=79*b+188*F
                        assert (t-B-1)//2-l-1>K and t-A<=2*x-2*l-5
                        cases[2]+=1
    print('terminal arithmetic [pairs sparse/dense, triples]',cases)


def turns():
    delta=Q(1,1946)-Q(1,4000)
    N=10**9
    assert delta*N>11 and (delta*N-11)**2>64*N
    N=500_000_000
    assert delta*N>15 and (delta*N-15)**2>32*N
    # Reachable prefixes using ordinary picks with turn counter.
    @lru_cache(None)
    def walk(N,mask,d,j,h,a):
        if not mask:return
        bits=mask
        while bits:
            p=bits&-bits
            bits-=p
            u=p.bit_length()
            if u>=d:
                if j>=2:
                    H=(1+isqrt(16*(j-1)*N-7))//2
                    assert h+1<=H
                if j==2:assert h+1<=2+(isqrt(8*a-7)-1)//2
                walk(N,mask^p,u-d,j+1,h+1,u if j==1 else a)
            else:
                walk(N,mask^p,d-u,j,h+1,a)
    for N in range(1,11):walk(N,(1<<N)-1,0,1,0,0)
    print('reachable histories through N=10, distinct augmented states',walk.cache_info().currsize)
    print('numerical coefficient checks passed')


if __name__=='__main__':
    suffix()
    additive()
    prices()
    turns()
