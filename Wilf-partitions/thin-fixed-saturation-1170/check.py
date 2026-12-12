"""Small integer tests independent of the limiting estimates."""
from itertools import product
from math import factorial


def involutions(todo, done):
    if not todo:
        yield done
        return
    x, *rest = todo
    yield from involutions(rest, {**done, x: x})
    for y in rest:
        yield from involutions([i for i in rest if i != y], {**done, x: y, y: x})


def baseline(k, f):
    return (k*(k+1)*(k+2) + f*(f*f-1)) // 6


n_rank = n_cross = 0
for k in range(1, 11):
    inds = list(range(1, k+1))
    codes = set()
    for sig in involutions(inds, {}):
        fixed = tuple(i for i in inds if sig[i] == i)
        f = len(fixed)
        r = (k-f)//2
        z = [i-r-j for j, i in enumerate(fixed, 1)]
        excess0 = 2*sum(x*x for x in z) + 2*sum(
            j*(f-j)*(z[j]-z[j-1]) for j in range(1, f))
        off2 = sum((i+sig[i]-k-1)**2 for i in inds if sig[i] != i)
        assert sum(i*sig[i] for i in inds) == baseline(k, f) + excess0 + off2//2
        n_rank += 1
        lo = [i for i in inds if 2*i < f <= 2*sig[i]]
        hi = sorted(sig[i] for i in lo)
        internal = tuple((i, sig[i]) for i in inds if i < sig[i] and i not in lo)
        rest = [i for i in inds if i not in hi]
        weights = {j: 2*sum(sig[i] for i in inds if i >= j) for j in inds}
        for j in rest:
            if 2*j < f:
                assert 4*weights[j] >= f*f
            else:
                assert 2*sig[j] >= f
                assert weights[j] >= f*sum(i >= j for i in rest)
        for increments in product(range(3), repeat=len(hi)):
            gap = dict(zip(hi, increments))
            y = tuple(1 + hi.index(sig[i]) + sum(gap[j] for j in hi if j <= sig[i])
                      for i in lo)
            code = (fixed, internal, y)
            assert code not in codes
            codes.add(code)
            assert len(set(y)) == len(hi)
            assert sum(weights[j]*gap[j] for j in hi) >= (
                2*sum(i*v for i, v in enumerate(y, 1)) -
                2*sum(i*i for i in range(1, len(y)+1)))
            n_cross += bool(hi)

def simplex(r, S, j=2):
    if j > r:
        yield ()
        return
    for x in range(S//j + 1):
        for tail in simplex(r, S-j*x, j+1):
            yield (x,) + tail


def weight(pi):
    return sum(i*j for i, j in pi.items())


def swap(pi, r):
    def p(i):
        return 2*r+1-i if i in (r, r+1) else i
    return {p(i): p(j) for i, j in pi.items()}


n_tests = n_fill = n_swap = 0
for r in range(2, 8):
    for S in range(5, 31, 5):
        vecs = list(simplex(r, S))
        assert len(vecs)*factorial(r-1)*factorial(r) >= S**(r-1)
        n_tests += 1
        f = r*3+5
        k = f+2*r
        for parity in (0, 1):
            M = 10000 + parity
            n = baseline(k, f) + M
            fixed = list(range(r+1, r+f+1))
            exchange = (sum(fixed) - n) % 2
            seen = set()
            for xs in vecs:
                assert max(xs)**2*r <= M*M
                pi = {i: i for i in fixed+[1]}
                available = list(range(1, S+r+1))
                for i, x in enumerate(xs, 2):
                    y = available.pop(x)
                    assert x < y <= x+r
                    v = r+f+y
                    pi[i], pi[v] = v, i
                if exchange:
                    pi = swap(pi, r)
                    n_swap += 1
                assert (n-weight(pi)) % 2 == 1
                v = (n-weight(pi)+1)//2
                assert v > max(pi)
                pi[1], pi[v] = v, 1
                assert len(pi) == k and weight(pi) == n
                assert sum(i == j for i, j in pi.items()) == f
                assert all(pi[j] == i for i, j in pi.items())
                code = tuple(sorted(pi.items()))
                assert code not in seen
                seen.add(code)
                if exchange:
                    pi = swap(pi, r)
                used = []
                for i, x in enumerate(xs, 2):
                    yy = pi[i] - r - f
                    assert x == yy-1-sum(zz < yy for zz in used)
                    used.append(yy)
                n_fill += 1

print('PASS: rank involutions:', n_rank, 'crossing encodings:', n_cross)
print('PASS: simplex tests:', n_tests, 'exact fillers:', n_fill, 'swaps:', n_swap)
