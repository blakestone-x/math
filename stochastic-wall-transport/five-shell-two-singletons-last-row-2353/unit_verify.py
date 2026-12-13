"""Exact rank-four shell-2466 support census and shell-33 tests.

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
    return (x[0]+y[0],x[1]+y[1],x[2]+y[2])


def sub(x, y):
    return tuple(a-b for a,b in zip(x,y))


def dot(x, y):
    return x[0]*y[0]+x[1]*y[1]+x[2]*y[2]


def norm(x):
    return dot(x,x)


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


B = shell(2466)
assert len(B)==720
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
            # Geometry-only safe prefilter against the positive anchor face;
            # each surviving coefficient must pair with at least one basis vector.
            V=strip | set(A) | set(map(neg,A))
            forced=V-strip
            while True:
                bad=set()
                for x in V-forced:
                    for y in A:
                        h=add(x,y)
                        if norm(h)<=norm(n) and any(x not in (p,q) and p in V and q in V
                                                   for p,q in sums.get(h,())):
                            break
                    else:
                        bad.update((x,neg(x)))
                if not bad:
                    break
                V-=bad
            for L,R in product((-1,2),repeat=2):
                flags['anchor patterns'] += 1
                core = forced_anchors(A,L,R)
                labels = frozenset(product({-1,1,L,-L,0},{-1,1,R,-R,0}))
                C0 = {x:labels for x in V-forced}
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
    assert len(cases)==1050
    print('shell size, unordered rectangles before symmetry:',
          len(B),sum(len(L)*(len(L)-1)//2 for L in sums.values()))
    print('anchor census:', sorted(flags.items()))
    import hashlib
    print('branch stream SHA256 (n, A, first, second, first surviving, second tested):',
          hashlib.sha256(''.join(str(row)+'\n' for row in cases).encode()).hexdigest())
    print('two-witness totals:',*[sum(c[i] for c in cases) for i in range(2,6)])
    assert flags['rectangles'] == 3124 and flags['two witnesses'] == 1050



def face_tests():
    D2 = {add(p,p) for p in shell(33)}
    directions = {add(q,q) for q in shell(1)}
    survivors = Counter()
    faces = 0
    for n,pairs in sorted(sums.items()):
        if norm(n) <= 4*441 or tuple(sorted(map(abs,n))) != n:
            continue
        for (a,b),(c,d) in combinations(pairs,2):
            faces += 1
            r,s = sub(a,b), sub(c,d)
            X = {r,s,neg(r),neg(s)}  # twice centered offsets
            assert len(X)==4 and norm(r)==norm(s)
            # No translate, including a half-integral one, of all four corners.
            assert not any(all(add(sub(p,r),z) in D2 for z in X) for p in D2)
            for q in directions:
                for i,j in product((r,neg(r)),(s,neg(s))):
                    assert not ((add(i,q) in D2 or add(j,q) in D2) and
                                (sub(i,q) in D2 or sub(j,q) in D2))
                if all(norm(add(q,z)) <= 4*33 for z in X):
                    if dot(q,n) != 0:
                        # Out-of-plane segment gives eight exposed vertices,
                        # requiring orthogonality to both short axes.
                        assert any(dot(q,x) != 0 for x in X)
                        continue
                    # In-plane segment: q/2 must be a half-axis.
                    assert any({add(q,f), sub(q,f), sub(f,q),neg(add(q,f))} == X
                               and dot(q,f)==0 for f in (sub(z,q) for z in X))
                    survivors[(norm(n),norm(r))] += 1
    print('long normalized faces:',faces)
    print('exceptional (4|d|^2,4|corner|^2) counts:',sorted(survivors.items()))
    assert set(survivors)=={(9792,72),(9802,62),(9826,38)}
    # A positive-shell unit triple in real dimension 3 is a single pair
    # by the generic-leading-mode lemma; no integer search is needed for this.
    for t in range(1,128):
        value = 409*(128-t)
        assert not any(value % a == 0 and isqrt(value//a)**2 == value//a
                       for a in range(1,t+1))
    print('small normal products: 1..127, all primitive factors checked')
    print('Unit branch exact checks passed.')


if __name__ == '__main__':
    support_census()
    face_tests()
