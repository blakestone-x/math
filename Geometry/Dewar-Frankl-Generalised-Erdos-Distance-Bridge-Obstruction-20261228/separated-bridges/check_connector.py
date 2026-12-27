"""Exact diagnostics for connector.md and the opposite-terminal square argument.

Run with Python 3.10+ and assertions enabled. All lengths are squared, and
probabilities use rational arithmetic. These are finite consistency checks,
not proofs of the geometric inputs or their uniform asymptotic constants.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from itertools import permutations, product
from math import lcm, prod

if not __debug__:
    raise SystemExit("Enable assertions to run this diagnostic.")

P = tuple(product(range(4), range(3)))[:11]
n = len(P)


def length(i, j):
    (x, y), (z, t) = P[i], P[j]
    return (x-z)**2 + (y-t)**2


def color(e):
    i, j = e
    return length(i, j), i % 2


def coupling(d, forbidden):
    """Solve the capacitated bipartite transport with integral masses."""
    m = sum(d.values())
    vertices = sorted(d)
    assert len(set(d.values())) >= 2
    for p in vertices:
        assert 8*sum(d[q] for q in vertices if (p, q) in forbidden) <= m
        assert 8*sum(d[q] for q in vertices if (q, p) in forbidden) <= m
    left = {p: (0, p) for p in vertices}
    right = {p: (1, p) for p in vertices}
    src, dst = (-1, -1), (2, -1)
    residual = defaultdict(Counter)
    for p in vertices:
        residual[src][left[p]] = residual[right[p]][dst] = d[p]*m
        for q in vertices:
            if (p, q) not in forbidden:
                residual[left[p]][right[q]] = 2*d[p]*d[q]
    # For fixed rows, minimizing over column cuts is separable.
    for mask in range(1 << len(vertices)):
        rows = [p for j, p in enumerate(vertices) if (mask >> j) & 1]
        supply = m*sum(d[p] for p in rows)
        cap = sum(min(m*d[q], sum(residual[left[p]][right[q]] for p in rows))
                  for q in vertices)
        assert cap >= supply
    total = 0
    while total < m*m:
        seen, todo = {src: None}, deque([src])
        while todo and dst not in seen:
            u = todo.popleft()
            for v, c in residual[u].items():
                if c > 0 and v not in seen:
                    seen[v] = u
                    todo.append(v)
        assert dst in seen
        path, u = [], dst
        while u != src:
            path.append((seen[u], u))
            u = seen[u]
        add = min(residual[u][v] for u, v in path)
        for u, v in path:
            residual[u][v] -= add
            residual[v][u] += add
        total += add
    W = {(p, q): F(residual[right[q]][left[p]], m*m)
         for p in vertices for q in vertices}
    for p in vertices:
        assert sum(W[p, q] for q in vertices) == F(d[p], m)
        assert sum(W[q, p] for q in vertices) == F(d[p], m)
        for q in vertices:
            assert W[p, q] <= F(2*d[p]*d[q], m*m)
            if (p, q) in forbidden:
                assert W[p, q] == 0
    return W


def collision_matrix(data):
    """data consists of (entry, exit, record) for individual drawings."""
    buckets = defaultdict(list)
    for p, q, rec in data:
        buckets[rec].append((p, q))
    K = Counter()
    for bucket in buckets.values():
        for (p, q), (r, t) in product(bucket, repeat=2):
            K[(p, r), (q, t)] += 1
    return K


def multiply(f, A):
    out = Counter()
    for (u, v), c in A.items():
        out[v] += f[u]*c
    return out


def inner(f, K, g):
    return sum(f[u]*c*g[v] for (u, v), c in K.items())


def transpose(A):
    return Counter({(v, u): c for (u, v), c in A.items()})


def fillings(d, w, forbidden):
    """All triangles or 4-cycles (with opposite terminals) on allowed pairs."""
    records = defaultdict(list)
    for p, q in permutations(sorted(d), 2):
        if (p, q) in forbidden:
            continue
        for inside in permutations(set(range(n)) - {p, q}, w-2):
            cycle = (p, inside[0], q, *inside[1:])
            rec = tuple(map(length, cycle, cycle[1:]+cycle[:1]))
            records[p, q].append((inside, rec))
        assert len(records[p, q])*2 >= n**(w-2)
    data = [(p, q, r) for (p, q), bucket in records.items() for _, r in bucket]
    K = collision_matrix(data)
    B = max(max(Counter((t[j], t[2]) for t in data).values()) for j in [0, 1])
    for A in (K, transpose(K)):
        rows = Counter()
        for (u, v), val in A.items():
            rows[u] += val
        assert max(rows.values()) <= len(d)*n**(w-2)*B
    return records, K


def entropy_check(atoms, words, c):
    """Exponentiate 2H(chain)-H(word) <= log(c) using a common denominator."""
    den = lcm(*(p.denominator for p in atoms))
    assert sum(p*f for p, f in atoms.items()) == sum(words.values()) == 1
    atom_weights = {int(p*den): count for p, count in atoms.items()}
    word_weights = Counter(int(p*den) for p in words.values())
    assert sum(v*c0 for v, c0 in word_weights.items()) == den
    # exp(den H) = den^den / product (integer weight)^(weight).
    def factor(weights):
        return prod(v**(v*f) for v, f in weights.items())
    assert den**den * factor(word_weights) <= c**den * factor(atom_weights)**2


def injective_counts(U, phase, records, w):
    """Independently enumerate all vertex injections, not edge sequences."""
    valid = set(U)
    counts = Counter()
    for x, p, q, y in permutations(range(n), 4):
        e, f = ((x, p), (y, q)) if not phase else ((p, x), (q, y))
        if e not in valid or f not in valid or not records.get((p, q)):
            continue
        for inside in permutations(set(range(n)) - {x, p, q, y}, w-2):
            if w == 3:
                z, = inside
                rec = length(p, z), length(z, q), length(q, p)
            else:
                z, t = inside
                rec = length(p, z), length(z, q), length(q, t), length(t, p)
            counts[((color(e), color(f)), (rec,))] += 1
    return counts


def fixture(U, w, steps):
    m = len(U)
    assert len(set(U)) == m and all(a != b for a, b in U)
    assert len({color(e) for e in U}) > len({length(*e) for e in U})
    # Phase 0 traverses X -> Y. Phase 1 traverses Y -> X.
    d = [Counter(e[j] for e in U) for j in (0, 1)]
    assert set(d[0]) != set(d[1])
    records, K, W = [], [], []
    for law in d:
        bad = {(p, p) for p in law}
        tiny = [p for p in law if law[p] == 1]
        if len(tiny) >= 2:
            bad.add((tiny[0], tiny[1]))
        W.append(coupling(law, bad))
        rec, mat = fillings(law, w, bad)
        records.append(rec)
        K.append(mat)
    A = collision_matrix((i, j, color((i, j))) for i, j in U)
    AT = collision_matrix((j, i, color((i, j))) for i, j in U)
    assert AT == transpose(A) and A != AT
    one = Counter({z: 1 for z in product(range(n), repeat=2)})
    # Explicit ordered drawings compared with the matrix transfer.
    D = multiply(one, AT)
    energies = []
    for phase in (0, 1):
        v = one
        for j in range(steps):
            move = (phase + j) % 2
            if j:
                v = multiply(v, K[move])
            v = multiply(v, [A, AT][move])
        counts = Counter()
        injective = Counter()
        probs, atoms, marg = Counter(), Counter(), Counter()
        for chain in product(U, repeat=steps):
            directed = tuple(e[::-1] if (phase+j) % 2 else e
                             for j, e in enumerate(chain))
            choices = []
            for j in range(1, steps):
                p, q = directed[j-1][1], directed[j][0]
                choices.append(records[(phase+j) % 2].get((p, q), ()))
            if not all(choices):
                continue
            joint = F(1, m)
            for j in range(1, steps):
                i = (phase+j) % 2
                p, q = directed[j-1][1], directed[j][0]
                joint *= m*W[i][p, q] / (d[i][p]*d[i][q])
            assert joint <= F(2**(steps-1), m**steps)
            for j, e in enumerate(chain):
                marg[e, j] += joint
            atom = joint/prod(map(len, choices))
            assert atom <= F(1, m)*F(4, m*n**(w-2))**(steps-1)
            colors = tuple(map(color, chain))
            for fillings0 in product(*choices):
                word = colors, tuple(v[1] for v in fillings0)
                counts[word] += 1
                if steps == 2:
                    entries = (*directed[0], *fillings0[0][0], *directed[1])
                    if len(set(entries)) == w+2:
                        injective[word] += 1
                    if atom:
                        atoms[atom] += 1
                        probs[word] += atom
        energy = sum(t*t for t in counts.values())
        assert energy == sum(v.values()) > 0
        assert all(marg[e, j] == F(1, m) for e in U for j in range(steps))
        if steps == 2:
            assert injective == injective_counts(U, phase, records[1-phase], w)
            assert 0 < sum(injective.values()) < sum(counts.values())
            if phase == 1:
                assert inner(D, K[0], D) == energy
                assert sum(t*t for t in injective.values()) <= energy
            entropy_check(atoms, probs, energy)
        energies.append(energy)
    print("vertices", w, "steps", steps, "edges", m,
          "phase_collisions", *energies)
    return Counter(length(*e) for e in U)


def square_check():
    # A pinned line is the real axis. Test the line intersection count and
    # inversion even when several matches project to the same geometric line.
    points = tuple(product(range(-3, 4), repeat=2))
    lines = Counter((x, X) for (x, y), (X, Y) in product(points, repeat=2)
                    if x*x+y*y == X*X+Y*Y > 0 and (x or X))
    crossings = 0
    for b, B in permutations([-3, -2, -1, 1, 2, 3], 2):
        if b*b == B*B:
            continue
        h, H = F(b, b*b-B*B), F(B, b*b-B*B)
        assert (h/(h*h-H*H), H/(h*h-H*H)) == (b, B)
        hits = {l: m for l, m in lines.items() if 2*(l[0]*h-l[1]*H) == 1}
        D, peak = sum(hits.values()), max(hits.values(), default=0)
        pairs = sum(hits[l]*hits[k] for l, k in permutations(hits, 2))
        assert pairs >= D*(D-peak)
        crossings += bool(pairs)
    assert crossings > 0
    print("unequal_radius_crossings", crossings)


if __name__ == "__main__":
    U = tuple((i, j) for i in range(9) for j in (i+1, i+2) if (i, j) != (3, 5))
    V = tuple((i, j) for i in range(10) for j in (i+1, (i+3) % n)
              if (i, j) not in {(1, 4), (6, 9)})
    m0 = fixture(U, 3, 2)
    fixture(U, 3, 3)
    m1 = fixture(V, 4, 2)
    # The two laws can use different labels and different family sizes.
    weights = [F(2, 5), F(3, 5)]
    M = weights[0]*len(U) + weights[1]*len(V)
    averaged = Counter()
    sampled = Counter()
    for nu, edges, mult in zip(weights, [U, V], [m0, m1]):
        for r, count in mult.items():
            averaged[r] += nu*count
        for edge in edges:
            sampled[length(*edge)] += (nu*len(edges)/M)/len(edges)
    assert sum(sampled.values()) == 1 and all(sampled[r]*M == v for r, v in averaged.items())
    assert sum(p*p for p in sampled.values())*M*M == sum(v*v for v in averaged.values())
    print("mixture_mass", M, "averaged_energy", sum(v*v for v in averaged.values()))
    square_check()
    print("PASS")
