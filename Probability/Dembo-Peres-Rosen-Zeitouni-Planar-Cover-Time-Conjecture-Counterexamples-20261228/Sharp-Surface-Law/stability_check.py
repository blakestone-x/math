"""Exact finite tests of periodic diagonal rigidity and both stability bounds.

Python 3.10+, standard library. Recomputes the effective matrix directly
from the edge incidence matrix. No Fourier routine or numeric optimizer.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product

ZERO = (0, 0)


def matchings(rows, cols, full):
    """Place diagonals from the least undecided vertex. Track occupied faces."""
    n = rows*cols
    choices = [[] for _ in range(n)]
    used = set()
    p = [None]*n
    for i in range(rows):
        for j in range(cols):
            v = i*cols+j
            for a, b in product((-1, 1), repeat=2):
                w = ((i+a) % rows)*cols+(j+b) % cols
                face = ((i+min(a, 0)) % rows, (j+min(b, 0)) % cols)
                if w > v:
                    choices[v].append((w, face, a, b))

    def step(v):
        while v < n and p[v] is not None:
            v += 1
        if v == n:
            yield tuple(p)
            return
        if not full:
            p[v] = ZERO
            yield from step(v+1)
            p[v] = None
        for w, face, a, b in choices[v]:
            if p[w] is None and face not in used:
                p[v], p[w] = (a, b), (-a, -b)
                used.add(face)
                yield from step(v+1)
                used.remove(face)
                p[v] = p[w] = None

    yield from step(0)


def laplace_schur(n, edges):
    """Eliminate n-1 anchored potentials, leaving the two physical tilts."""
    size = n+1
    mat = [[0]*size for _ in range(size)]
    for v, w, a, b in edges:
        row = [(n-1, a), (n, b)]
        if v:
            row.append((v-1, -1))
        if w:
            row.append((w-1, 1))
        for i, x in row:
            for j, y in row:
                if i <= j:
                    mat[i][j] += x*y
    old = 1
    for k in range(n-1):
        h = mat[k]
        d = h[k]
        assert d > 0
        for i in range(k+1, size):
            r = mat[i]
            t = h[i]
            for j in range(i, size):
                r[j], rem = divmod(d*r[j]-t*h[j], old)
                assert rem == 0
        old = d
    den = old*n
    return (F(mat[n-1][n-1], den), F(mat[n-1][n], den), F(mat[n][n], den))


def test(rows, cols, full):
    n = rows*cols

    def index(v, a, b):
        i, j = divmod(v, cols)
        return ((i+a) % rows)*cols+(j+b) % cols

    grid = [(v, index(v, a, b), a, b)
            for v in range(n) for a, b in ((1, 0), (0, 1))]
    patterns = {tuple((a*(-1)**(v % cols), b*(-1)**(v//cols))
                      for v in range(n))
                for a, b in product((-1, 1), repeat=2)} if not (rows % 2 or cols % 2) else set()
    seen = set()
    counts = Counter()
    for p in matchings(rows, cols, full):
        counts["total"] += 1
        edges = grid[:]
        q = [int(z != ZERO) for z in p]
        r = [a*b for a, b in p]
        missing = n-sum(q)
        cost = sum((r[v]+r[w])**2 for v, w, _, _ in grid)
        energy = 0
        divergence = [[0, 0] for _ in range(n)]
        split = [[0, 0] for _ in grid]
        for v, (a, b) in enumerate(p):
            if a == 1:
                w = index(v, a, b)
                assert p[w] == (-a, -b)
                edges.append((v, w, a, b))
        # Scale the trial gradients by 6 so all entries are integers.
        for k, (v, w, a, b) in enumerate(edges):
            dx = [6*a+p[w][0]-p[v][0], 6*b+p[w][1]-p[v][1]]
            for i, x in enumerate(dx):
                energy += x*x
                divergence[v][i] += x
                divergence[w][i] -= x
                if k < len(grid):
                    split[k][i] += x
                else:
                    assert not x % 2
                    for y in (v, index(v, 0, b)):
                        split[2*y][i] += x//2
                    for y in (v, index(v, 1, 0)):
                        split[2*(y if b > 0 else index(y, 0, -1))+1][i] += b*x//2
        for k, (v, w, a, b) in enumerate(grid):
            assert split[k][b] == 6+q[v]+q[w]
            assert split[k][a] == r[v]+r[w]
        assert energy <= 96*n-16*missing
        harmonic = all(a == b == 0 for a, b in divergence)
        counts["harmonic"] += harmonic
        # For the two largest full periods, sample nonharmonic matrices
        # deterministically. All harmonic cases still get exact elimination.
        if n > 24 and not harmonic and counts["total"] % 23:
            continue
        xx, xy, yy = laplace_schur(n, edges)
        counts["eliminated"] += 1
        assert (xx+yy == F(energy, 36*n)) == harmonic
        det = xx*yy-xy*xy
        assert det > 0
        loss = F(missing+cost, n)
        # lambda+B <= 28000*(4/3-sqrt(det)) <= 56000*(lambda+B).
        high, low = F(4, 3)-loss/28000, F(4, 3)-2*loss
        assert high > 0 and det <= high**2 and det >= max(0, low)**2
        optimal = det == F(16, 9)
        assert optimal == (p in patterns) == (loss == 0)
        assert optimal == (harmonic and not missing and sum(r) == 0)
        if optimal:
            assert p not in seen
            seen.add(p)
    assert patterns == seen
    mode = "perfect" if full else "partial"
    print(f"{rows}x{cols} {mode}: {counts['total']} patterns, "
          f"{counts['harmonic']} harmonic, {counts['eliminated']} matrices, "
          f"{len(seen)} optimal")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    for m, n in ((3, 3), (3, 4), (4, 4)):
        test(m, n, False)
    for m, n in ((4, 4), (4, 6), (8, 4), (6, 6)):
        test(m, n, True)
    print("PASS finite matching tests only")
