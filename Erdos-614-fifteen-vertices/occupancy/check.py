"""Exact certificate and finite tests for the heavy-branch occupancy bound.
Use standard-library Python 3.10 or later with assertions enabled.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import isqrt
from random import Random


def certificate():
    M, U = 256, 9900
    D, R = 2*M*U, U*10**9
    Q = 2000*D*R
    params = [(9, 75), (10, 65), (11, 49)]
    ps = [(F(l, 10), F(w, 100)) for l, w in params]
    r = F(7, 16)
    w0 = sum(w for l, w in ps)
    w1 = sum(l*w for l, w in ps)
    assert (w0, w1) == (F(189, 100), F(233, 125))
    a = F(6, 5)
    # Small a. The clipping corrections are increasing, the polynomial
    # part after subtraction of the high-weight line is decreasing.
    assert F(1095, 1000)**2 < a < F(11, 10)**2
    assert w0*F(2, 5)*F(11, 10) < r+w1/2
    loss = sum(w*max(0, a-l*l)**2/(16*l) for l,w in ps)
    assert w0*F(4, 15)*a*F(1095, 1000)-w1*a/2-loss > r*a-1
    assert w1/2 > 2*r
    assert 9*w1/2-w0-sum(w*l**3/3 for l,w in ps) > 2*r*9-2

    def phi(x, y):
        sx = isqrt(x*R*R//D)
        sy = isqrt(y*R*R//D)
        return sum(w*(x*min(l*R, 10*sy) + y*min(l*R, 10*sx)
                      - R*(min(10*D, l*x)+min(10*D, l*y)))
                   for l,w in params)

    mesh = {F(j, 100) for j in range(120, 901)}
    mesh.update(1/l+1/k for l,_ in ps for k,_ in ps)
    assert {F(132,100), F(176,100), F(312,100)} <= mesh
    margins = [[], []]
    for z in sorted(mesh):
        assert U % z.denominator == 0
        a = int(z*D)
        s = max(F(0), 3*(F(154,100)-z), F(3,2)*(F(176,100)-z),
                F(7,40)*(z-F(312,100)))
        S = s*Q/D
        assert S.denominator == 1
        S = int(S)
        cuts = [min(int(D/l), a-int(D/l)) for l,_ in ps]
        intercept = min(phi(j,a-j)-S*j for j in cuts)
        total = 0
        for k in range(M+1):
            x = k*(a//(2*M))
            p = phi(x, a-x)
            if k % 64 == 0:  # Compare against direct rational formulas.
                u, v = F(x, D), F(a-x, D)
                def root(z):
                    return F(isqrt(z.numerator*R**2//z.denominator), R)
                val = sum(w*(u*min(l,root(v))+v*min(l,root(u))
                             -min(1,l*u)-min(1,l*v))/2 for l,w in ps)
                assert F(p,Q) == val
            total += (1 if k in (0,M) else 2)*min(p,intercept+S*x)
        for i in range(2):
            m = F(total,2*M*Q)-(i+1)*(r*z-1)
            assert m > F(1, 1000)
            margins[i].append((m,z))
    print("mesh", len(mesh), "by", M+1, "samples", len(mesh)*(M+1))
    for j,v in enumerate(margins,1):
        m,z = min(v)
        print("line", j, "minimum lower margin", m, "at", z)
    print("interpolation penalty", F(1,10000))
    assert 12*r*F(8,3) == 14
    print("occupancy defect constant", F(2,3)**3/F(15,4)**2)
    print("failure constant", 12*r*F(8,3))


def triangle_checks():
    trials = 0
    for m in range(2, 6):
        edges = list(combinations(range(m), 2))
        for state in product(range(3), repeat=len(edges)):
            g = {ij if z == 1 else ij[::-1]
                 for ij,z in zip(edges,state) if z}
            q = sum((i,k) in g and (j,k) in g
                    for i,j in g for k in range(m))
            e = len(g)
            assert 3*m*q >= 3*e**2-m*m*e
            trials += 1
    # Independent inclusions with rational probabilities. Work in units
    # of 1/D^3 to count the expected transitive triples.
    random = Random(614)
    D = 31
    for m in range(3, 23):
        for _ in range(50):
            w = defaultdict(int)
            for i,j in combinations(range(m), 2):
                if random.randrange(2):
                    i,j = j,i
                w[i,j] = random.randrange(D+1)
            e = sum(w.values())
            q = sum(w[i,j]*w[i,k]*w[j,k] for i,j,k in permutations(range(m),3))
            assert 3*m*q >= 3*e*e*D-m*m*e*D**2
    # Cyclic orientations of complete tripartite graphs give equality.
    for r in range(1, 21):
        m = 3*r
        g = {(i,j) for i in range(m) for j in range(m) if (j-i)%3 == 1}
        assert not any((i,k) in g and (j,k) in g
                       for i,j in g for k in range(m))
        assert 3*len(g) == m*m
    print("partial orientations", trials, "weighted tests", 1000,
          "cyclic equality examples", 20)


def saturated_graph(s, D):
    """The construction in Section 09. Return just the small component."""
    m = 2*s+1
    assert D >= 2+s*(m-2)
    adj = []
    def new():
        adj.append(set())
        return len(adj)-1
    def add(path):
        for x,y in zip(path,path[1:]):
            adj[x].add(y)
            adj[y].add(x)
    a,b,c,p = (new() for _ in range(4))
    star = [[new() for _ in range(s*(m-2))] for _ in range(2)]
    expected = set()
    for _ in range(D-1):
        x,y = new(),new()
        base = [(x,a,b,c,p,y)] + [(x,new(),new(),new(),new(),y)
                                  for _ in range(m-1)]
        for path in base:
            add(path)
        expected.add((x,y))
        leaves = [iter(side) for side in star]
        for i in range(m):
            for step in range(1,s+1):
                j = (i+step)%m
                u,v = base[i][2], base[j][3]
                expected.add((u,v))
                for _ in range(m-2):
                    first = next(leaves[0]) if i == 0 else new()
                    last = next(leaves[1]) if j == 0 else new()
                    add((u,first,new(),new(),last,v))
        assert not any(list(t) for t in leaves)
    return adj, expected, (a,b,c,p)


def inspect(s, D):
    # Compute paths from the undirected adjacency list, independently of
    # the designated cycles and of the chart labels in the construction.
    graph, expected, T = saturated_graph(s,D)
    m = 2*s+1
    assert max(map(len,graph)) == D
    paths = defaultdict(list)
    color = {0:0}
    todo = deque([0])
    while todo:
        u = todo.popleft()
        for v in graph[u]:
            if v not in color:
                color[v] = 1-color[u]
                todo.append(v)
            assert color[v] != color[u]
    assert len(color) == len(graph)
    for start in range(len(graph)):
        row = [(start,)]
        for j in range(1, 6):
            row = [p+(v,) for p in row for v in graph[p[-1]] if v not in p]
            if j < 5:
                # Two distinct halves of a cycle of length 2j would fail.
                assert len(set(p[-1] for p in row)) == len(row)
        for p in row:
            paths[start,p[-1]].append(p)
    heavy = {k:v for k,v in paths.items() if len(v) > 2}
    assert set(heavy) == expected | {k[::-1] for k in expected}
    assert set(map(len,heavy.values())) == {m}
    assert all(len({p[1] for p in ps}) == len(ps) for ps in paths.values())
    cycles, ends = set(),defaultdict(set)
    for (x,y), ps in paths.items():
        if x >= y:
            continue
        for a,b in combinations(ps,2):
            c = a + b[1:-1][::-1]
            assert len(set(c)) == 10
            for w in (c,c[::-1]):
                for j in range(10):
                    v = w[j:]+w[:j]
                    ends[v[:5]].add((v[-1],v[5]))
                    if v[0] == min(v) and v[1] < v[-1]:
                        cycles.add(v)
    assert all(x == u or y == v for row in ends.values()
               for (x,y),(u,v) in combinations(row,2))
    counts = Counter(sum((c[i],c[i+5]) in heavy for i in range(5))
                     for c in cycles)
    pairs = m*(m-1)//2
    assert counts == {1:(D-1)*pairs*(pairs-1), 2:(D-1)*pairs}
    branches = set(p for row in heavy.values() for p in row)
    inc,out = Counter(),Counter()
    edges = {}
    for row in heavy.values():
        for i,j in permutations(row,2):
            if (i[2],j[3]) in heavy:
                inc[j] += 1
                out[i] += 1
                assert (j,i) not in edges
                edges[i,j] = j[:4][::-1] + i[1:3]
    assert Counter(edges.values()) == inc
    assert all(i[::-1] in branches and out[i] == inc[i[::-1]] for i in branches)
    selected = {p for p in branches if inc[p] >= s and out[p] >= s}
    k = Counter(p[1:-1] for p in selected)
    assert k[T] == D-1 and k[T[::-1]] == D-1
    assert all(inc[p] == out[p] == s for p in selected if p[1:-1] == T)
    triples = {}
    for i,j in edges:
        for h in heavy[i[0],i[-1]]:
            if (i,h) in edges and (j,h) in edges:
                key = (*h[:3],i[1],j[1],j[2])
                assert key not in triples
                triples[key] = (i,j,h)
    assert len(triples) == 2*(D-1)*m*s*(s-1)//2
    print("saturation", (s,D), "vertices", len(graph), "ten-cycles",
          len(cycles), "ordered heavy branches", len(branches),
          "triangle keys", len(triples), "occupancy", k[T])


if __name__ == "__main__":
    certificate()
    triangle_checks()
    for s,D in ((1,3),(1,7),(2,8),(2,11)):
        inspect(s,D)
