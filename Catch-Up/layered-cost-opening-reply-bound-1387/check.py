"""Verification of rational layer arithmetic and direct small-game regressions."""
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from math import ceil, isqrt

lam=Q(1801,4203)
rho=Q(3,4)-Q(1,4804)
assert lam == Q(3,7)-Q(2,29421) == rho/(1+rho)
assert 3/(1-lam)>5
assert 1201*Q(20,8406)<3


def layers():
    length=area=0
    last=Q(1,2)
    for a in range(3,13):
        mu=Q(1,a+1)-Q(1,600)
        A=Q(1,a)
        B=min(Q(1,a-1),3*mu/2)
        assert 0<A<B<=last
        mass=(B-A)*(mu-(A+B)/3)
        assert mass>0
        last=A
        length+=B-A
        area+=mass
        print(a,'band',A,B,'integral',mass)
    assert area==Q(239471,56160000)>Q(1,240)
    assert length<=Q(5,12)
    print('length',length,'area',area,'surplus',area-Q(1,240))
    for N in [700,560000,10**6,10**9]:
        old=ceil((Q(3,7)-Q(1,80000))*N+4)
        new=ceil(lam*N+4)
        assert old>=new
        print('N',N,'old',old,'new',new,'extra',old-new)
    N=30_000_000_000
    room=(Q(2,29421)-Q(1,30000))*N-15
    assert room>0 and room**2>32*N
    assert 2+Q(1201*(20*2+48),8406)<15
    print('uniform first-response cutoff checked at',N)


def edgecases():
    cases=[0,0,0]
    for b in range(301):
        for g in sorted({0,b//5,min(b,b//5+1),b//2,b}):
            for l in [0,1,5,b]:
                F=1+l+2*g
                h=l+g
                x=(3602*b+4803)//4804+5*h+7
                K2=b+2*F
                assert 8406*x>=3602*(x+b)+1201*(20*h+28)
                assert K2<2*x
                for s in range(b+1):
                    t=x+s
                    if t<=2*x-2*l-3:
                        j=(t-1)//2-l
                        assert t-j<x
                        if 5*g<=b:
                            assert 2*j>min(K2,2*s+4*F)
                            cases[0]+=1
                        else:
                            assert j>min(b,2*s+F)
                            cases[1]+=1
                    else:
                        L=t-2*x+2*l+5
                        R=min(x-1,t-K2-2*l-5)
                        assert L>=3 and R>b-s-1
                        assert 1201*(R-L+1-h-F)>=600*(b+3*F)
                        assert (t-R-1)//2-l-1>K2//2 and t-L<=2*x-2*l-5
                        cases[2]+=1
    print('terminal arithmetic [pairs sparse/dense, triples]',cases)
    cases=[0,0,0]
    for b in [*range(1,2001),24020,120100,240200]:
        x=(3602*b+4803)//4804+5
        K=(b+1)//2
        assert 2*x>b+3
        for s in range(b):
            t=x+s
            if t<=2*x-3:
                j=(t-1)//2
                assert j<t-j<x
                assert j>min(K,s+3) and 2*(t-j)>min(b+3,2*s+6)
                cases[0]+=1
            elif t>=3*K+6:
                assert t//3-1>K and t//3+2<x
                cases[1]+=1
            else:
                L=max(2,t-2*x+3)
                R=min(K,t-2*K-3)
                assert 1201*(R-L)>=600*b and R>b-s-1
                cases[2]+=1
    print('opening-one terminal arithmetic',cases)


def closure():
    # Explore all witnesses and all cheapest ascending prefixes for small b.
    counts=[0,0,0]
    def visit(S,x,t,g,l):
        low=[j for j in range(1,x) if j in S]
        bad={p+z for p in low for z in low if p<=z and p+z<x and p+z not in S}
        assert len(bad)<=l+2*g
        counts[0]+=1
        counts[1]+=len(bad)
        for w in S:
            if w<=t:continue
            C=S-{w,t}
            for d in range(1,w-t):
                if w-d not in C:continue
                options=[ys for ys in parts(d,d) if all(p in C for p in ys)]
                if not options:continue
                for ys in options:
                    counts[2]+=len(ys)>1
                    visit(C-set(ys),x,w-d,g,l)
                break
    for b in range(1,11):
        x=b+1
        for h in range(4):
            for holes in combinations([j for j in range(1,x+b+1) if j!=x],h):
                g=sum(j>x for j in holes)
                visit(frozenset(range(1,x+b+1))-set(holes),x,x,g,h-g)
    assert counts[2]>0
    print('closure trees [nodes, exceptional sums, multiple prefixes]',counts)


@lru_cache(None)
def parts(t,cap):
    if t==0:return ((),)
    return tuple((j,)+rest for j in range(1,min(t,cap)+1) for rest in parts(t-j,j-1))


@lru_cache(None)
def value(S,x):
    if not S:return -int(x>0)
    best=-1
    bits=S
    while bits:
        p=bits&-bits
        bits-=p
        j=p.bit_length()
        child=value(S^p,abs(x-j))
        best=max(best,child if j<x else -child)
        if best==1:break
    return best


def games():
    rows=0
    for n in range(2,18):
        full=(1<<n)-1
        for r in range(2,n+1):
            if r<lam*n+4:continue
            S=full^(1<<(r-1))
            assert value(S,r)>=0 and value(S^1,r-1)>=0
            rows+=1
    print('opening and reply pairs through N=17',rows,'minimax states',value.cache_info().currsize)


if __name__=='__main__':
    layers()
    edgecases()
    closure()
    games()
