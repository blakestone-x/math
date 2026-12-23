#!/usr/bin/env python3
"""Exact, solver-free checker for the six five-list support-pattern bounds.
Uses integer polynomial expansion and rational arithmetic only. Input JSON
files choiceS-cert-{i}-6.json, i=0,...,5, in the checker directory.
"""
from itertools import combinations, permutations
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from pathlib import Path
import json, sys

PATTERNS = ((), (3,), (3,5), (3,5,9), (3,5,9,17), (3,5,6))
LOWER = Fraction(3999,10000)
TARGET = Fraction(2,5)

def permute_mask(m,p):
    return sum(1<<p[i] for i in range(5) if (m>>i)&1)

def supports(E):
    pairs=[(1<<a)|(1<<b) for a,b in combinations(range(5),2)]
    return [1<<i for i in range(5)]+[p for p in pairs if p not in E]+[31^e for e in sorted(E)]

def check(i,path):
    E=PATTERNS[i]
    data=json.loads(path.read_text())
    assert tuple(data['E'])==E
    assert Fraction(data['target'])==TARGET
    S=supports(E)
    assert len(S)==15 and len(set(S))==15
    # Check the enlarged support system is admissible at deficit two.
    assert all(a|b!=31 for a,b in combinations(S,2))
    idx={s:i for i,s in enumerate(S)}
    group=[p for p in permutations(range(5)) if {permute_mask(m,p) for m in E}==set(E)]
    row_group=[tuple(idx[permute_mask(S[j+5],p)]-5 for j in range(10)) for p in group]
    assert all(sorted(p)==list(range(10)) for p in row_group)

    @lru_cache(None)
    def row_key(a):
        return min(tuple(sorted(p[j] for j in a)) for p in row_group)

    @lru_cache(None)
    def expand_singletons(a):
        # Singleton mass i is 1 - sum of nonsingleton masses incident with i.
        if not any(a):return {():1}
        i=next(i for i,e in enumerate(a) if e)
        b=list(a);b[i]-=1
        old=expand_singletons(tuple(b));new=defaultdict(int,old)
        for j,s in enumerate(S[5:]):
            if (s>>i)&1:
                for q,c in old.items():
                    new[tuple(sorted(q+(j,)))]-=c
        return {q:c for q,c in new.items() if c}

    def expand(mono):
        a=tuple(mono.count(i) for i in range(5))
        b=tuple(j-5 for j in mono if j>=5)
        out=defaultdict(int)
        for p,w in expand_singletons(a).items():
            out[row_key(tuple(sorted(p+b)))]+=w
        return out

    def union(indices):
        x=0
        for j in indices:x|=S[j]
        return x

    # Independent complete enumeration of all inclusion-minimal support covers.
    # Each member has a private list, so there are at most 5 members.
    W=defaultdict(Fraction)
    cover_count=0
    for k in range(1,6):
        for mono in combinations(range(15),k):
            if union(mono)!=31:continue
            if any(union(mono[:j]+mono[j+1:])==31 for j in range(k)):continue
            cover_count+=1
            for r,c in expand(mono).items():W[r]+=c
    # Polynomial identity is in row-orbit coefficient sums: averaging a product
    # over the support automorphism group preserves these sums, and all averaged
    # products are nonnegative on the original row-sum polytope.
    W[()]-=TARGET
    residual=defaultdict(Fraction,W)
    nterms=0
    for zz,qq in data['coefficients']:
        mono=tuple(zz);q=Fraction(qq)
        assert mono==tuple(sorted(mono)) and all(type(j) is int and 0<=j<15 for j in mono)
        assert len(mono)<=6 and q>=0
        if not q:continue
        nterms+=1
        for r,c in expand(mono).items():residual[r]-=q*c
    err=sum(abs(c) for c in residual.values())
    # If R is invariant, the sum of absolute row-orbit coefficient sums is
    # exactly its coefficient l1 norm. Thus on x in [0,1]^10, |R(x)| <= err.
    assert err <= TARGET-LOWER, (i,err)
    if 'error_bound' in data:assert err==Fraction(data['error_bound'])
    else:assert err==0
    print(f'PASS pattern={i}, group={len(group)}, covers={cover_count}, '
          f'nonnegative_terms={nterms}, exact_residual_l1={err}')
    return err

if __name__=='__main__':
    base=Path(__file__).resolve().parent
    args=[int(x) for x in sys.argv[1:]]
    ids=args if args else list(range(6))
    for i in ids:check(i,base/f'choiceS-cert-{i}-6.json')
    if not args:
        # e < 68/25 by truncating e series at degree four and majorizing tail.
        eup=sum(Fraction(1,mathfac) for mathfac in [1,1,2,6,24])+Fraction(1,120)/(1-Fraction(1,6))
        assert eup<Fraction(68,25)
        assert (1-Fraction(25,68))**2 < LOWER
        print('PASS all six patterns: Omega_S >= 3999/10000 > (1-exp(-1))^2')

