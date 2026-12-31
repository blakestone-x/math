#!/usr/bin/env python3
"""Replay no-carry / single-large greedy coin reduction on small exact formulas.
Clause literals use signed indices (positive=variable, negative=negation).
Enumerate ALL generated high/low subsets, including malformed selections.
Compare to independent exhaustive satisfying assignment and greedy oracle.
"""
from itertools import product
import random
def sat(F,bits):
    return all(any(bits[abs(v)-1]==int(v>0) for v in C) for C in F)
def run(F,m):
    q=len(F); H=1<<(m+1)
    T=sum(10**i for i in range(m))+sum(4*10**(m+j) for j in range(q))
    high=[];low=[]
    for i in range(1,m+1):
        for b in (0,1):
            a=10**(i-1)
            for j,C in enumerate(F):
                a+=sum(abs(v)==i and int(v>0)==b for v in C)*10**(m+j)
            high.append(a);low.append((1<<(m-i)) if b else 0)
    for j in range(q):
        for v in (1,2):
            high.append(v*10**(m+j));low.append(0)
    nums=[H*a+v for a,v in zip(high,low)]
    offset=2*(sum(nums)+H*T+(1<<m)+3)
    W=offset+H*T+(1<<m)
    sats={sum(b<<(m-i-1) for i,b in enumerate(bits)) for bits in product((0,1),repeat=m) if sat(F,bits)}
    codes=set(); denoms={1,2}
    # Enumerate all high/low subsets by exact pair doubling, retaining
    # duplicates to audit every distinct selection rather than only its sum.
    sums=[(0,0)]
    for h,l in zip(high,low):
        sums += [(x+h,y+l) for x,y in sums]
    for U,v in sums:
        assert 0<=v<(1<<m)
        # Check no high decimal carries by independent digit maxima.
        assert all((U//10**i)%10<=2 for i in range(m))
        assert all((U//10**(m+j))%10<=6 for j in range(q))
        c=offset+H*U+v
        assert offset<=c<2*offset
        denoms.add(c)
        if U==T:codes.add(v)
    assert codes==sats
    assert offset<=W<2*offset
    # On unsatisfiable formulas the no-carry equality still passes;
    # on satisfiable formulas assert exact largest coin and query parity.
    if sats:
        r=W;greedy=[]
        while r:
            c=max(c for c in denoms if c<=r)
            mult,r=divmod(r,c)
            greedy.append((c,mult))
        assert greedy[0]==(offset+H*T+max(sats),1)
        assert all(c in (1,2) for c,k in greedy[1:])
        assert (any(c==1 for c,k in greedy))==bool(max(sats)&1)
    return len(sums),int(bool(sats))
def main():
    rng=random.Random(241118137)
    total=cases=satisfiable=0
    # Include repeated literals, tautologies, unit/empty/zero-clause cases.
    tests=[(1,[]),(1,[[1]]),(1,[[-1]]),(1,[[1,-1,1]]),
           (1,[[1],[-1]]),(2,[[]]),(2,[[1,-1,2],[-2,-2,-2]])]
    for m in range(1,5):
        for q in range(5):
            for rep in range(15):
                F=[[rng.choice((-1,1))*rng.randint(1,m) for _ in range(rng.randrange(4))] for _ in range(q)]
                tests.append((m,F))
    for m,F in tests:
        n,yes=run(F,m)
        total+=n;cases+=1;satisfiable+=yes
    print('PASS',cases,'formulas',satisfiable,'satisfiable','all-subset checks',total)
if __name__=='__main__':main()
