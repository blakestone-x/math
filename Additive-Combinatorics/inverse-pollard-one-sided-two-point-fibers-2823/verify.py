"""Finite controls for the one-sided two-fiber inverse criterion."""
from collections import Counter
from itertools import product


def test_grid(rows, modulus):
    sites = tuple(product(range(rows), range(modulus)))
    subs = [frozenset(x for i,x in enumerate(sites) if (mask >> i) & 1)
            for mask in range(1,1 << len(sites))]

    def plus(x,y):
        return x[0]+y[0], (x[1]+y[1]) % modulus

    def period(X):
        return tuple(k for k in range(modulus)
                     if all((i,(j+k) % modulus) in X for i,j in X))

    def compressed(X):
        if modulus % 2 or modulus//2 not in periods[X]:
            return None
        return sorted({(i,j % (modulus//2)) for i,j in X})

    def criterion(X,Y,q):
        if X is None or Y is None:
            return False
        if len(X) > len(Y):
            X,Y = Y,X
        r,s = len(X),len(Y)
        if r == 1:
            return True
        if r == s == q+1 and len({(i+k,(j+l) % (modulus//2))
                                   for (i,j),(k,l) in zip(X,reversed(Y))}) == 1:
            return True
        # A noninjective Y cannot be a reflection of an injective X.
        steps = {(k-i,(l-j) % (modulus//2))
                 for Z in (X,Y) for (i,j),(k,l) in zip(Z,Z[1:])}
        return len(steps) == 1 and next(iter(steps))[0] > 0

    periods = {X:period(X) for X in subs}
    quotient = {X:compressed(X) for X in subs}
    trials = strict = unbounded_second = 0
    for A in subs:
        if max(Counter(i for i,j in A).values()) > 2:
            continue
        a = len(A)
        for B in subs:
            b = len(B)
            conv = Counter(plus(x,y) for x in A for y in B)
            counts = Counter(conv.values())
            depth = len(conv)
            T = 0
            for t in range(1,min(a,b)+1):
                T += depth
                depth -= counts[t]
                D = t*(a+b-t)-T
                if a == 2 and t == 1:
                    (i,j),(k,l) = A
                    expected = i == k and (j-l) % modulus in periods[B]
                else:
                    expected = (t%2 == 1 and criterion(quotient[A],quotient[B],t//2))
                assert (D > 0) == expected, (A,B,t,D,expected)
                trials += 1
                if D > 0:
                    strict += 1
                    assert D == 1
                    assert len(period(conv)) >= 2
                    assert period(conv) == period({x for x,m in conv.items() if m >= t})
                    if t >= 2:
                        assert len(period(conv)) == 2
                        assert all(v == 2 for v in Counter(i for i,j in B).values())
                    if max(Counter(i for i,j in B).values()) > 2:
                        unbounded_second += 1
    print("rows, kernel, threshold checks, strict, strict with B over cap:",
          rows, modulus, trials, strict, unbounded_second)


def controls():
    # Z x C8, involution (0,4), with nontrivial kernel in the quotient.
    trials = 0
    for r in range(2,12):
        for s in range(r,14):
            for d in (0,1,2,3):
                X = [(i,d*i % 4) for i in range(r)]
                Y = [(i,(d*i+1) % 4) for i in range(s)]
                A = [(i,j+e) for i,j in X for e in (0,4)]
                B = [(i,j+e) for i,j in Y for e in (0,4)]
                conv = Counter((i+k,(j+l) % 8) for i,j in A for k,l in B)
                for t in range(1,2*r+1):
                    D = t*(2*r+2*s-t)-sum(min(v,t) for v in conv.values())
                    assert D == t%2
                    trials += 1
    # Non-progressions with arbitrary reflexion, one ordered image per H-coset.
    for r in range(3,25):
        A = [(i*i,i%4+e) for i in range(r) for e in (0,4)]
        conv = Counter((i-k,(j-l) % 8) for i,j in A for k,l in A)
        for t in range(1,2*r+1):
            D = t*(4*r-t)-sum(min(v,t) for v in conv.values())
            assert (D > 0) == (t == 2*r-1)
            trials += 1
    print("additional progression/reflection thresholds:", trials)


if __name__ == "__main__":
    for shape in ((4,2),(3,3),(2,4)):
        test_grid(*shape)
    controls()
