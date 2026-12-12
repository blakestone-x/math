"""Exact arithmetic, blocker identities, additive bottleneck and direct game checks."""
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil

lam = Q(36,85)
assert lam == Q(3,7)-Q(3,595)
assert 3*1946 > 9*595
assert lam/(1-lam) == Q(36,49)
delta = Q(3,595)-Q(1,400)
assert 1+Q(49*11,85)<8 and Q(49*19,85)<11
for N,a,c in [(50000000,256,19),(20000000,128,27)]:
    assert delta*N>c and (delta*N-c)**2 > a*N
print('early-turn and first-response constants verified')
for N in [560000,10**6,10**9]:
    print('N',N,'1412',ceil(Q(119,278)*N+4),'new',ceil(lam*N+6))


def prices():
    # opening and arbitrary guards evaluated at the smallest integral x
    branches=[0,0]
    for b in [*range(1,801),9000,10**5]:
        for spec in (True,False):
            cases=[(0,0)] if spec else [(0,0),(1,0),(0,1),(2,3),(10,11),(b//8,b//9),(b,0),(0,b)]
            for l,g in cases:
                h=l+g
                if spec:
                    x=(36*b+425+48)//49
                    F=0
                    K=(b+1)//2
                    C=3
                    assert 98*x>=72*b+285+49*11
                    assert x-2-(b-1)//2>1 and 6*x>=4*b+27
                    assert 85*(x+1)>=36*(x+b)+85*6
                else:
                    x=(36*b+48)//49+11*h+8
                    F=1+l+2*g
                    K=b//2+F
                    C=h+F+1
                    assert 85*x>=36*(x+b)+49*(11*h+8)
                    assert 98*x>=72*b+370*F+37*h-59+49*(2*C+5+2*l)
                    assert 6*x>=4*b+6*F+10*l+2*C+19
                    assert x-1-b//2-h>F
                for s in range(b):
                    t=x+s
                    if t<=2*x-2*l-3:
                        j=(t-1)//2-l
                        assert j<t-j<x
                        if spec:
                            assert 2*j>min(b+3,2*s+6)
                        else:
                            assert j>min(K,s+2*F)
                        branches[0]+=1
                        continue
                    A=t-2*x+2*l+5
                    B=min(x-1,t-2*K-2*l-5)
                    assert A>=3 and B>=max(2*A,A+b-s)
                    assert (t-B-1)//2-l-1>K and t-A<=2*x-2*l-5
                    if B<x-1:
                        p=B+1
                        # toughest upper inequality: smallest p, largest q
                        R=(b-int(spec))//2+C-p
                        assert t-p<=2*x-3-2*R
                    branches[1]+=1
    print('terminal arithmetic [pairs, triples]',branches)


def blocks():
    # Enumerate canonical arbitrary-witness chains, not just minimax witnesses.
    # Check all contiguous end windows and thresholds, so real inversions
    # exercise the blocker count even on short chains without a late suffix.
    totals=[0,0,0,0,0]
    for b in range(2,21):
        def walk(t,high,rows):
            q=len(rows)
            totals[0]+=1
            for a in range(q):
                for M in range(1,b+1):
                    group=[(u,w,c) for u,w,c in rows[a:] if 2*c>M]
                    if not group:continue
                    d=group[-1][2]
                    n=len(group)
                    blockers={w-d for u,w,c in group if c>d}
                    allU={u for u,w,c in rows}
                    assert not (allU&blockers)
                    for i,(u,w,c) in enumerate(rows):
                        if c>d and i>=a and 2*c>M:
                            assert w-d in {v for _,v,_ in rows[:i]}
                    assert len(blockers)>=n-d+M//2
                    assert all(3*(a+1)<=2*z<=2*(b-d) for z in blockers|{u for u,w,c in group})
                    assert 4*n<=2*b-3*a-M
                    totals[1]+=1
                    totals[2]+=bool(blockers)
                    totals[3]=max(totals[3],len(blockers))
            for M in range(1,b+1):
                if sum(c<=M for u,w,c in rows)<M-2:continue
                assert 36*q+13*M<=24*b+72
                assert 49*(2*q+M+1)<=72*b+285
                totals[4]+=1
            used={d for u,w,d in rows}
            for w in high:
                d=next((j for j in range(2,w-t) if j not in used and w-j in high),None)
                if d is None:continue
                u=w-d
                assert u>t and 2*u>=3*(q+1)
                walk(u,{v for v in high if v>u and v!=w},rows+[(u,w,d)])
        walk(0,set(range(2,b+1)),[])
    print('chains through b=20 [nodes, windows, positive blocker windows, max blockers, M checks]',totals)


def additive():
    # All possible survivor sets up through M, using the smallest F that
    # permits both the upper survivor count and additive exceptions.
    counts=[0,0,0]
    for M in range(1,17):
        for mask in range(1<<M):
            P={i+1 for i in range(M) if mask>>i&1}
            missed={p+r for p in P for r in P if p+r<=M and p+r not in P}
            F=max(1+len(missed),sum(3*p>2*M for p in P))
            assert sum(3*p<=M for p in P)<=2*F-1
            assert sum(3*p>M and 2*p<=M for p in P)<=F
            counts[0]+=1
            # Check terminal clearing lemma at any feasible A: the required
            # Y contains all high members, with total <= M-A.
            for A in range(3,M//2+1):
                if sum(p for p in P if p>=A)>M-A:continue
                assert len(P)<=len(missed)+1
                counts[1]+=1
                counts[2]+=bool(P) and max(P)>=A
    print('abstract sets [suffix checks, clearing checks, positive required removals]',counts)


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
    counts=[[0,0,0],[0,0,0],[0,0,0]]
    for N in range(1,18):
        full=(1<<N)-1
        for r in range(1,N+1):
            if 85*r>=36*N+49*8:
                v=value(full,r)
                assert v>=0
                counts[0][v+1]+=1
            if 85*r<36*N+85*6:continue
            mask=full^(1<<(r-1))
            for j,v in enumerate((value(mask,r),value(mask^1,r-1)),1):
                assert v>=0
                counts[j][v+1]+=1
    print('minimax N<=17 [available intact, after r, after 1 and r] [loss, draw, win]',counts)


if __name__=='__main__':
    prices()
    blocks()
    additive()
    games()
