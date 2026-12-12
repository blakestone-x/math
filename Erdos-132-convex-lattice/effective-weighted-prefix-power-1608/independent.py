#!/usr/bin/env python3
"""Independent stress tests for power_v1. Not the proof or its source verifier."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import isqrt
from functools import lru_cache

def lensq(a,b):
    return sum((x-y)**2 for x,y in zip(a,b))

def turn(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])

def extremes(pts):
    if len(pts)<=2: return set(pts)
    def side(seq):
        stack=[]
        for x in seq:
            while len(stack)>1 and turn(*stack[-2:],x)<=0: stack.pop()
            stack.append(x)
        return set(stack)
    return side(sorted(pts)) | side(sorted(pts,reverse=True))

def rank_test():
    grid=list(product(range(4),range(3)))
    nn=hits=tight=0
    for k in range(2,len(grid)+1):
        for A in combinations(grid,k):
            nn+=1
            R=set(A); depth={}; i=0
            while R:
                E=extremes(R); assert E
                i+=1
                for v in E: depth[v]=i
                R-=E
            vals={lensq(*p) for p in combinations(A,2)}
            rank={d:j for j,d in enumerate(sorted(vals,reverse=True),1)}
            for p,q in combinations(A,2):
                s=rank[lensq(p,q)]+1-depth[p]-depth[q]
                assert s>=0
                tight+=s==0
                hits+=1
    print("strict peeling:",nn,"sets",hits,"pairs",tight,"tight")
    return grid

def matrix_test(A):
    dist={(p,q):lensq(p,q) for p,q in product(A,repeat=2)}
    lengths=sorted(set(dist.values())-{0}, reverse=True)
    configs=uses=matrices=0
    for j,threshold in enumerate(lengths,1):
        count=defaultdict(set)
        bylength=defaultdict(set)
        eligible=[]
        for p,u,v in permutations(A,3):
            a,b,c=sorted([dist[p,u],dist[p,v],dist[u,v]])
            if turn(p,u,v)==0 or c<=a+b: continue
            cols=[(dist[p,z],dist[u,z],dist[v,z]) for z in A
                  if min(dist[p,z],dist[u,z],dist[v,z])>=threshold]
            assert len(set(cols))==len(cols)
            h=len(cols)
            if h<3: continue
            eligible.append((dist[p,u],h))
            configs+=1
            inds=set(permutations(cols,3))
            assert len(inds)==h*(h-1)*(h-2)
            uses+=len(inds)
            for M in inds:
                count[M].add(dist[p,u])
                bylength[dist[p,u]].add(M)
        assert len(count)<=j**9
        matrices+=len(count)
        assert all(len(q)<=2048 for q in count.values())
        for c in range(2,10):
            D=c**3-c
            pinned={s for s,M in bylength.items() if len(M)>=D}
            assert len(pinned)*D<=sum(map(len,count.values()))<=2048*j**9
            assert all(s in pinned or h<=c for s,h in eligible)
    print("catalogue:",configs,"base occurrences",uses,"matrices with repetitions",matrices,"distinct across separate prefix tests")

def layers_test():
    tested=0
    for J in range(1,9):
        for sizes in product(range(4),repeat=J):
            visit2=0
            for j,a in enumerate(sizes,1):
                if 2*j<=J+1: visit2+=a
                for i,b in enumerate(sizes[:j-1],1):
                    if i+j<=J+1:
                        target=a if a<b else b
                        visit2+=2*target
            N=sum(sizes)
            slack=(2*J+1)*N-visit2
            assert slack>=0 and slack**2>=2*J*(J+1)*N*N
            tested+=1
    # Exhaust all allowed prefix lengths, not just the interior critical point.
    n=0
    for J in range(1,1001):
        z=0
        for k in range(1,J+1):
            z+=2*min(k-1,J+1-k)+(2*k<=J+1)
            t=max(0,2*k-J)
            assert z==k*k-t*(t-1)//2
            s=(2*J+1)*k-z
            assert s>=0 and s*s>=2*J*(J+1)*k*k
            n+=1
    print("weighted layer directions:",tested,"height vectors;",n,"initial sections")

def block_test():
    # For fixed row/column weights, solve a relaxation of maximum occupied-edge
    # benefit directly. Forbid inversions only when both *block* gaps are >=2.
    # The state records the largest column used through row r-2 and in row r-1.
    k=4
    words=list(product(range(3),repeat=k))
    O=[tuple(i for i in range(k) if mask>>i&1) for mask in range(1<<k)]
    choices={hi:[o for o in O if not o or o[0]>=hi-1] for hi in range(-1,k)}
    n=0; best=F()
    for a,b in product(words,repeat=2):
        costs=[{o:sum(min(ar,b[i]) for i in o) for o in O} for ar in a]
        @lru_cache(None)
        def dp(r,hi,last):
            if r==k: return 0
            return max(costs[r][o]+dp(r+1,max(hi,last),o[-1] if o else -1)
                       for o in choices[hi])
        z=dp(0,-1,-1)
        assert z<=2*(sum(a)+sum(b))
        best=max(best,F(z,max(1,sum(a)+sum(b))))
        dp.cache_clear()
        n+=1
    print("weighted occupation DP: max over all 4x4 relaxed grids for",n,"weight profiles; max ratio",best)

def repeats_test():
    # A set of target columns reached on BOTH sides must lie in a short
    # common window. Choose all left and right subsets under the cross-gap
    # restriction; test the repeated-target cap for odd gaps 1..17.
    N=10
    sub=[{i for i in range(N) if mask>>i&1} for mask in range(1<<N)]
    mn=[min(s,default=N) for s in sub]
    mx=[max(s,default=-1) for s in sub]
    cnt=0
    for r in range(1,18,2):
        largest=0
        for l,h in enumerate(mx):
            for b,f in enumerate(mn):
                if h-f>=r: continue
                v=(l&b).bit_count()
                assert v<=r
                largest=max(largest,v);cnt+=1
        assert largest==min(N,r)
    print("two-sided visits:",cnt,"admissible reachability pairs, 9 odd gaps")

def slack_test():
    assert F(2**11*16**3*4,3)<2**24
    assert 168+18*12+6*24+5*72==888
    assert F(2,3)+F(3,16)+F(192,4096)==F(173,192)
    assert F(31,32)-F(173,192)-F(4,3*32)-F(576,36864)==F(1,96)
    assert 2**528 >= max(2**102,36864,128)
    tests=[*range(1,1001),10**9+7,2**1024+1]
    for K in tests:
        n=2**888*K**72
        J=32*K; q=4096*J*J; c=2*K
        R=max(F(1),F(2**11*J**9,c**3-c))
        assert n>=max(2**96*(2*J)**6,2**168*q**18*R**6,128*K)
        # Upper bound for L by exact radical flooring (not 2J/3).
        L=2*J+1-isqrt(2*J*(J+1))
        assert (1+L+3*c+F(192*J**3,q))*n+576*J**4 < (J-K)*n
        # Trace the sparse-anchor scale all the way through the Cauchy step.
        T=128*R*q*q
        assert F(n,q)>=2**26*T**4
        Q=32*q*T
        assert n>=2**96*Q**6
    print("numeric transfers:",len(tests),"K values; analytic minimum margin >= Jn/96")

if __name__=="__main__":
    assert __debug__
    A=rank_test()
    matrix_test(A)
    layers_test()
    block_test()
    repeats_test()
    slack_test()
    print("PASS: independent finite diagnostics, not formal verification.")
