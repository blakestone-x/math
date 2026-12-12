"""Exact checks of the split-hole tests and ordinary single-pick minimax."""
from itertools import combinations
from functools import lru_cache


def sufficient(N,x,l,g):
    return 7*x>=3*N+16*l+12*g+22-3*((N-x)%2)


def proposed(N,x,l,g):
    F=1+l+2*g
    return 3*x>N+6*F+4+4*l and 7*x>=3*N+6*F+16*l+16


def arithmetic():
    counts=[0,0,0]
    for b in range(241):
        for l in range(9):
            for g in sorted({0,min(1,b),b//6,b//3,b}):
                B=b//2+1+l+2*g
                x=(3*B+5*l+9)//2
                N=x+b
                assert sufficient(N,x,l,g) and not sufficient(N-1,x-1,l,g)
                assert not proposed(N-1,x-1,l,g)
                assert 2*x>b+2*(1+l+2*g)
                for s in range(b+1):
                    t=x+s
                    if t>=2*x-2*l-2:
                        n=x-B-1
                        assert B>=5*l+6 and n>=4*l+2
                        assert 3*l+6<=t-3*B<=3*n-3*l-3
                        counts[2]+=1
                    elif t>=2*B+2*l+3:
                        j=(t-1)//2-l
                        assert B<j<t-j<x
                        counts[1]+=1
                    else:
                        j=B//2+1
                        top=min((t-1)//2,t-B-1)
                        assert s<j<=top<t-top<x and t-top>B
                        assert top-j+1>=s+l+2
                        counts[0]+=1
    print('terminal checks [charged pairs, protected pairs, triples]',counts)
    assert sufficient(100,55,0,5) and not proposed(100,55,0,5)
    assert 8406*61<3602*100+1201*128<=8406*62
    assert sufficient(500,234,1,6)
    assert 8406*(235-6)<3602*500+1201*(20*6+48)
    assert 8406*428520>=3602*10**6+1201*28
    assert not sufficient(10**6,428520,0,0)
    print('comparisons with 1387 passed')


def dense():
    boards=targets=0
    for n in range(2,23):
        universe=set(range(1,n+1))
        for l in range((n-2)//4+1):
            for holes in combinations(universe,l):
                sums={sum(T) for T in combinations(universe-set(holes),3)}
                J=range(3*l+6,3*n-3*l-2)
                assert all(t in sums for t in J)
                boards+=1
                targets+=len(J)
    print('dense triple boards and targets',boards,targets)


@lru_cache(None)
def value(mask,x):
    if not mask:return -int(x>0)
    best=-1
    bits=mask
    while bits:
        bit=bits&-bits
        bits-=bit
        p=bit.bit_length()
        outcome=value(mask^bit,abs(x-p))
        best=max(best,outcome if p<x else -outcome)
        if best==1:break
    return best


def minimax():
    counts=[[0,0,0],[0,0,0]]
    old=[0,0,0]
    extra=added=checks=original_extra=0
    for N in range(1,17):
        full=(1<<N)-1
        for S in range(1<<N):
            holes=full^S
            h=holes.bit_count()
            for x in range(1,N+1):
                low=(1<<(x-1))-1
                l=(holes&low).bit_count()
                missing=(holes>>(x-1))&1
                g=h-l-missing
                if missing:
                    new=before=False
                    prev=None
                    for p in range(1,(x+1)//2):
                        u=x-p
                        if not (S>>(p-1)&1 and S>>(u-1)&1):continue
                        post=holes|(1<<(p-1))
                        L=(post&((1<<(u-1))-1)).bit_count()
                        G=(post>>u).bit_count()
                        a=((holes&low)>>u).bit_count()
                        assert (L,G)==(l-a+1,g+a+1)
                        slack=7*u-3*N-16*l-12*g-50+4*a+3*((N-u)%2)
                        assert (slack>=0)==sufficient(N,u,L,G)
                        assert prev is None or prev>=slack
                        if prev is None:new=(slack>=0)
                        prev=slack
                        before |= proposed(N,u,L,G)
                        checks+=1
                    if 7*x>=3*N+23*l+12*g+57:assert new
                    latest=8406*(x-h)>=3602*N+1201*(20*h+48)
                else:
                    new=sufficient(N,x,l,g)
                    before=proposed(N,x,l,g)
                    latest=8406*x>=3602*N+1201*(20*h+28)
                if before:assert new
                if new:
                    v=value(S,x)
                    assert v>=0
                    counts[missing][1+v]+=1
                    extra+=not latest
                    added+=not before
                    if before and h<=5:
                        old[1+v]+=1
                        original_extra+=not latest
    assert old==[0,96,106] and original_extra==48
    print('original guards, h<=5 [loss,draw,win]',old,'outside 1387',original_extra)
    print('strengthened [available, missing] x [loss,draw,win]',counts)
    print('outside 1387 direct uniform tests',extra,'beyond original guards',added)
    print('transfer checks',checks,'minimax states',value.cache_info().currsize)


if __name__=='__main__':
    arithmetic()
    dense()
    minimax()
