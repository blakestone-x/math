"""Exact arithmetic for the cofactor exclusion. No project imports.

For each p of shell t, find all unordered decompositions 2p=u+v inside the
cofactor ball and in the required parity class by the parallelogram bound
|u-p|^2 <= top-t. Verify the required diameter condition two ways.
"""
from itertools import product, combinations
from math import isqrt
from collections import Counter

A,B,C,T,U = 32,33,441,2466,2467
def norm(p):
    return sum(x*x for x in p)
def plus(p,q):
    return tuple(x+y for x,y in zip(p,q))
def minus(p,q):
    return tuple(x-y for x,y in zip(p,q))

def sphere(t):
    # Direct cube iteration, both signs and zeros included without orbit assumptions.
    r=isqrt(t)
    return {v for v in product(range(-r,r+1),repeat=3) if norm(v)==t}

def main():
    if not __debug__:
        raise RuntimeError('assertions required')
    shells={t:sphere(t) for t in (A,B,C,T,U)}
    assert list(map(len,shells.values())) == [12,48,270,720,168]
    total_parity=sum(shells)%2
    assert U%2==total_parity!=T%2
    assert all(sum(p)%2 == t%2 for t,S in shells.items() for p in S)
    # Any cofactor or top-column decomposition contributing to 2p has
    # vectors p+d,p-d and norm(d)<=U-T by the parallelogram law (squared).
    r=isqrt(U-T)
    possible={}
    for p in shells[T]:
        choices=set()
        for d in product(range(-r,r+1),repeat=3):
            if norm(d)>U-T:
                continue
            u,v=plus(p,d),minus(p,d)
            if max(norm(u),norm(v))>U or any(norm(w)%2!=total_parity for w in (u,v)):
                continue
            assert d!=(0,0,0)
            assert norm(u)==norm(v)==U
            assert plus(u,v)==plus(p,p)
            choices.add(tuple(sorted((u,v))))
        if choices:
            possible[p]=choices
    assert set(possible)=={p for p in shells[T] if 0 in p}
    assert Counter(map(len,possible.values()))=={1:24}
    assert {tuple(sorted(map(abs,p))) for p in possible}=={(0,21,45)}
    # Alternative direct enumeration of top-shell pairs.
    independent={p for p in shells[T] if any(minus(plus(p,p),u) in shells[U]
                                             for u in shells[U])}
    assert independent==set(possible)
    min_diff=min(norm(minus(p,q)) for p,q in combinations(possible,2))
    assert min_diff==882 and min_diff>4*B
    for t in (A,B):
        multiplicity=Counter(plus(q,p) for q in possible for p in shells[t])
        assert len(multiplicity)==len(possible)*len(shells[t])
        assert max(multiplicity.values())==1
    # The two low planes are mutually orthogonal whenever each is single.
    for p,q in product(shells[A],shells[B]):
        assert len({tuple(i*x+j*y for x,y in zip(p,q))
                    for i,j in product((-1,1),repeat=2)})==4
    # Any single pair at T is collision-free with all three lower supports.
    for p in possible:
        for t in (A,B,C):
            assert {plus(q,p) for q in shells[t]}.isdisjoint(
                   {minus(q,p) for q in shells[t]})
    # Independent check of the f projection support restriction.
    for p in possible:
        modes={minus(q,p) for q in shells[U] if minus(plus(p,p),q) in shells[U]}
        assert len(modes)==2 and all(norm(m)==U-T for m in modes)
    # Original gap-dependent route, ceil sqrt lower-shell estimates.
    R=sum(1+isqrt(t-1) for t in (A,B,C,U-T))
    assert R==34 and R*R<U
    # Gap-free route: a maximal K-mode and any scalar g-mode.
    assert all(U-j>C for j in range(U-T+1))
    print('signed shell sizes', {t:len(s) for t,s in shells.items()})
    print('cofactor parity',total_parity,'admissible Q modes',len(possible),
          'minimum square separation',min_diff)
    print('gap-dependent squared bound',R*R,'<',U)
    print('gap-free energy contradiction',U-(U-T),'>',C)
    print('PASS finite arithmetic. Analytic and Laurent-polynomial steps require proof.')

if __name__=='__main__':
    main()
