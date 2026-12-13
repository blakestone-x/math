"""Exact rank-four shell-2467 support census and shell-441 tests.

The label 0 denotes any projective line outside the named lines in its ruling.
For two 0s the equality is unknown: never force a pairing or forbid a witness.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import isqrt


def neg(x):
    return tuple(-a for a in x)


def add(x, y):
    return tuple(a+b for a,b in zip(x,y))


def sub(x, y):
    return tuple(a-b for a,b in zip(x,y))


def dot(x, y):
    return sum(a*b for a,b in zip(x,y))


def norm(x):
    return dot(x,x)


def half(x):
    assert all(a % 2 == 0 for a in x)
    return tuple(a//2 for a in x)


@lru_cache(None)
def shell(t):
    S = set()
    for a in range(-isqrt(t), isqrt(t)+1):
        bmax = isqrt(t-a*a)
        for b in range(-bmax, bmax+1):
            c2 = t-a*a-b*b
            c = isqrt(c2)
            if c*c == c2:
                S.add((a,b,c))
                S.add((a,b,-c))
    return frozenset(S)


B = shell(2467)
assert len(B) == 168 and all(all(a % 2 for a in x) for x in B)
# Only nonzero sums of distinct points can witness a nonzero off-pair pairing.
sums = defaultdict(list)
for p,q in combinations(sorted(B), 2):
    if p != neg(q):
        sums[add(p,q)].append((p,q))
sums = {n:L for n,L in sums.items() if len(L) >= 2}


def may_pair(I, J):
    return all(x != y or x == 0 for x,y in zip(I,J))


def must_pair(I, J):
    return all(x != y for x,y in zip(I,J))


def forced_anchors(A, L, R):
    # A[0]+A[1] = A[2]+A[3] = n
    core = dict(zip(A, ((1,1),(L,R),(1,R),(L,1))))
    core.update({neg(x):neg(label) for x,label in list(core.items())})
    assert len(core) == 8
    return core


def propagate(n, initial, fixed):
    """Delete impossible labels to a fixed point; return None on contradiction."""
    C = dict(initial)  # values are immutable finite sets
    for x,I in fixed.items():
        if I not in C.get(x,()):
            return None
        C[x] = frozenset((I,))
    bound = norm(n)

    def possible(x,y):
        t = add(x,y)
        if norm(t) > bound:
            return False
        for p,q in sums.get(t,()):
            if x in (p,q) or p not in C or q not in C:
                continue
            if any(may_pair(I,J) for I in C[p] for J in C[q]):
                return True
        return False

    while True:
        changed = False
        for x in sorted([p for p in C if p > neg(p)]):
            forbidden = [I for y,I in fixed.items()
                         if y not in (x,neg(x)) and not possible(x,y)]
            keep = frozenset(J for J in C[x]
                             if all(not must_pair(I,J) for I in forbidden))
            if keep == C[x]:
                continue
            if x in fixed:
                return None
            if keep:
                C[x] = keep
                C[neg(x)] = frozenset(neg(J) for J in keep)
            else:
                del C[x], C[neg(x)]
            changed = True
        if not changed:
            return C


def cuts(A,L,R):
    a,b,c,d = A
    if L == -1:
        yield 0,sub(a,d)
    if R == -1:
        yield 1,sub(a,c)


def violates(x,I,cut):
    k,axis = cut  # twice the axis
    return abs(I[k]) != 1 or 2*dot(x,axis) != I[k]*norm(axis)


def choices(C, core, cut):
    return sorted((x,I) for x in C if x > neg(x) and x not in core
                  for I in C[x] if violates(x,I,cut))


def with_edge(fixed, x,I):
    assert x not in fixed or fixed[x] == I
    return fixed | {x:I, neg(x):neg(I)}


def support_census():
    flags = Counter()
    cases = []
    for n,pairs in sorted(sums.items()):
        # signed coordinate permutations on the entire ambient lattice
        if tuple(sorted(map(abs,n))) != n:
            continue
        strip = {x for x in B if 2*abs(dot(x,n)) < norm(n)}
        for (a,b),(c,d) in combinations(pairs,2):
            A = a,b,c,d
            flags['rectangles'] += 1
            for L,R in product((-1,2),repeat=2):
                flags['anchor patterns'] += 1
                core = forced_anchors(A,L,R)
                labels = frozenset(product({-1,1,L,-L,0},{-1,1,R,-R,0}))
                C0 = {x:labels for x in strip}
                C0.update({x:frozenset((I,)) for x,I in core.items()})
                C = propagate(n,C0,core)
                if C is None:
                    flags['contradiction'] += 1
                    continue
                if len(C) == 8:
                    flags['core only'] += 1
                    continue
                cuts_here = list(cuts(A,L,R))
                assert cuts_here
                for cut in cuts_here:
                    assert not any(violates(x,I,cut) for x,I in core.items())
                if any(not choices(C,core,cut) for cut in cuts_here):
                    flags['automatic cut'] += 1
                    continue
                assert L == R == -1 and len(cuts_here) == 2
                flags['two witnesses'] += 1
                first = choices(C,core,cuts_here[0])
                second = choices(C,core,cuts_here[1])
                accepted_first = tested_second = 0
                for x,I in first:
                    F = with_edge(core,x,I)
                    C1 = propagate(n,C,F)
                    if C1 is None:
                        continue
                    accepted_first += 1
                    for y,J in choices(C1,core,cuts_here[1]):
                        # Includes the option of the same witness for both cuts.
                        tested_second += 1
                        assert propagate(n,C1,with_edge(F,y,J)) is None
                cases.append((n,A,len(first),len(second),accepted_first,tested_second))
    assert len(cases)==16
    print('shell size, unordered rectangles before symmetry:',
          len(B),sum(len(L)*(len(L)-1)//2 for L in sums.values()))
    print('anchor census:', sorted(flags.items()))
    print('n, four corners, first/second initial, first survives, second tried')
    for row in cases:
        print(*row)
    print('two-witness totals:',*[sum(c[i] for c in cases) for i in range(2,6)])
    assert flags['rectangles'] == 172 and flags['two witnesses'] == 16


def residual_census():
    S = shell(441)
    G = shell(409)
    assert len(S)==270 and len(G)==192
    for s,t in ((32,2467),(33,2467),(33,441)):
        assert not any(dot(p,k)==0 for p in shell(s) for k in shell(t-s))
    print('three transverse exclusions checked')
    # A 409 chord on a plane of squared normal length V<=31 is impossible.
    for V in range(1,32):
        val = 409*(32-V)
        for t in range(1,V+1):
            if val % t == 0:
                assert isqrt(val//t)**2 != val//t
    print('small normal chord tests: V=1..31, all primitive factors 1..V')
    # No symmetry reduction. Test every first face with long normal e,
    # including its opposite, and all signs and interchanges of the other axes.
    seen = set()
    for n,pairs in sums.items():
        if norm(n) <= 4*441:
            continue
        e = half(n)
        for (a,b),(c,d) in combinations(pairs,2):
            f,g = half(sub(a,d)),half(sub(a,c))
            assert dot(e,f)==dot(e,g)==dot(f,g)==0
            assert norm(e)+norm(f)+norm(g)==2467
            offsets = frozenset((add(f,g), sub(f,g), sub(g,f), neg(add(f,g))))
            assert len(offsets)==4
            assert {add(e,z) for z in offsets} == {a,b,c,d}
            seen.add((e,offsets))
    print('signed long faces:', len(seen))
    all_offsets = {X for e,X in seen}
    half_choices = 0
    for X in all_offsets:
        z0 = min(X)
        # No translate has all four vertices on shell 441.
        assert not any(all(add(sub(p,z0),z) in S for z in X) for p in S)
        # No shell-409 frequency puts all four in the closed radius-21 ball.
        assert not any(all(norm(add(q,z)) <= 441 for z in X) for q in G)
        # Every choice of one offset from each of the two antipodal pairs.
        for a,b in combinations(sorted(X), 2):
            if a == neg(b):
                continue
            half_choices += 1
            assert not any((add(q,a) in S or add(q,b) in S) and
                           (sub(a,q) in S or sub(b,q) in S) for q in G)
    print('distinct centered rectangles, oriented half choices:', len(all_offsets),half_choices)
    print('All exact tests passed.')


if __name__ == '__main__':
    support_census()
    residual_census()
