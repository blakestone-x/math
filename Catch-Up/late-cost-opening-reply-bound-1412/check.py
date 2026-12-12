"""Exact suffix identities, arbitrary-witness chains, and direct minimax."""
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil

lam=Q(119,278)
assert lam==Q(3,7)-Q(1,1946)
assert lam/(1-lam)==Q(119,159) and 3/(1-lam)>5


def arithmetic():
    for N in (700,560000,10**6,10**9):
        old=ceil(Q(1801,4203)*N+4)
        new=ceil(lam*N+4)
        print('N',N,'1387',old,'new',new,'extra',old-new)
    for G in range(100_001):
        # Minimal q violating the claimed bound at fixed G.
        q=79*(G+1)
        b=2*q+G+1
        K=(b+1)//2
        H=G//2
        L=max(0,q-(6*b-4*K+8)//9+1)
        n=max(0,L-(3*H+1)//2)
        assert K==q+1+H and 9*L>=q-6*G+4*H-2
        assert 7*n>4*G+1-2*H+6*L
        assert 4*q>313*G+170
    print('suffix impossibility at critical q through G=100000')
    cases=[0,0,0]
    for b in [*range(1,2001),10000,100001]:
        x=(119*b+158)//159+5
        K=(b+1)//2
        assert 2*x>b+3 and 2*x-b-3>8 if b>=3 else x>=6
        for s in range(b):
            t=x+s
            if t<=2*x-3:
                j=(t-1)//2
                assert j<t-j<x and j>min(K,s+3)
                assert 2*(t-j)>min(b+3,2*s+6)
                cases[0]+=1
            elif t>=3*K+6:
                assert t//3-1>K and t//3+2<x
                cases[1]+=1
            else:
                A=max(2,t-2*x+3)
                B=min(K,t-2*K-3)
                assert 159*(B-A)>=79*b and B>b-s-1
                assert t-B>=2*K+3 and t-A<=2*x-3
                cases[2]+=1
    print('terminal [pair, triple, thin strip]',cases)


def closed():
    # Small arbitrary-witness chains never reach a nonempty late suffix.
    # Test its additive bottleneck separately on every truncated additive
    # survivor set through K=18. Permit all survivors >2K/3 to remain.
    cases=nonempty=exact=0
    for K in range(2,19):
        for mask in range(1<<(K-1)):
            P={p for p in range(2,K+1) if mask>>(p-2)&1}
            if any(a+c<=K and a+c not in P for a in P for c in P):continue
            H=sum(3*p>2*K for p in P)
            small=sum(2*p<=K for p in P)
            assert 2*small<=3*H+1
            cases+=1
            nonempty+=small>0
            exact+=small>0 and small==(3*H+1)//2
    print('closed sets through K=18 [all, positive small count, floor attained with positive count]',cases,nonempty,exact)


def chains():
    # Opening-one normalized chains; retained high labels are offsets from x.
    count=[0,0,0,0]
    for b in range(1,22):
        K=(b+1)//2
        low=frozenset(range(2,K+1))
        def visit(t,high,costs):
            q=len(costs)
            G=b-1-2*q
            H=G//2
            L=max(0,q-(6*b-4*K+8)//9+1)
            assert G>=0 and 159*q<79*b
            assert 9*L>=q-6*G+4*H-2
            P=low-set(costs[:q-L])
            assert len(low-set(costs))==H
            assert all(a+c>K or a+c in P for a in P for c in P)
            assert all(3*d<=2*K for d in costs[q-L:])
            assert sum(3*d<=K for d in P)<=H
            assert 2*sum(3*d>K and 2*d<=K for d in P)<=H+1
            n=sum(2*d>K for d in costs[q-L:])
            assert 2*n>=2*L-3*H-1 and 7*n<=4*G+1-2*H+6*L
            count[0]+=1
            count[1]+=L>0
            count[2]+=n>0
            count[3]=max(count[3],q)
            for w in high:
                d=next((d for d in range(2,w-t) if d not in costs and w-d in high),None)
                if d is None:continue
                u=w-d
                assert d<=K and 2*u>=3*(q+1)
                visit(u,{p for p in high if p>u and p!=w},costs+(d,))
        visit(0,set(range(2,b+1)),())
    print('chains through b=21 [nodes, positive L, positive n, maximum q]',count)


@lru_cache(None)
def value(mask,x):
    if not mask:return -int(x>0)
    best=-1
    bits=mask
    while bits:
        bit=bits&-bits
        bits-=bit
        p=bit.bit_length()
        child=value(mask^bit,abs(x-p))
        best=max(best,child if p<x else -child)
        if best==1:break
    return best


def games():
    rows=[[0,0,0],[0,0,0]]
    for N in range(2,18):
        for r in range(2,N+1):
            if r<lam*N+4:continue
            mask=(1<<N)-1-(1<<(r-1))
            for j,v in enumerate([value(mask,r),value(mask^1,r-1)]):
                assert v>=0
                rows[j][v+1]+=1
    print('minimax through N=17 [after r, after 1 then r] [loss, draw, win]',rows)


if __name__=='__main__':
    arithmetic()
    closed()
    chains()
    games()
