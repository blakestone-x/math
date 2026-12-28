"""Exact algebra checks for the tree proof, independent of asymptotic estimates."""
import os
import sys
import subprocess
from pathlib import Path
from exit_checks import check as disk_check
import sympy as s

I = s.eye(2)
n = 64
one = s.ones(n, 1)
coords = s.Matrix([[s.Rational(i, n), s.Rational(i*i if i >= 4 else i, n*n)]
                   for i in range(n)])
e = [I[:, 0], I[:, 1]]
nodes = [(lo, k) for k in [64, 32, 16, 8] for lo in range(0, n, k)]
members = {b: range(b[0], sum(b)) for b in nodes}
late = {b: b[0] + b[1]//2 for b in nodes}


def sq(v):
    return v.dot(v)


def mean(h, b):
    """Rows of h restricted to b, averaged as a column."""
    return h[b[0]:sum(b), :].T * s.ones(b[1], 1) / b[1]


def centered():
    nloc = 8
    p = s.Rational(1, nloc)
    q = s.sqrt(p)*s.ones(nloc, 1)
    H = s.Matrix(nloc, nloc, lambda i, j: 0 if i == j else 1/(j-i))
    signs = s.diag(*[(-1)**i for i in range(nloc)])
    Y = (signs*H-H*signs)/2
    omega = ((1-2*p)*s.eye(nloc)+q*q.T).inv()*Y*q
    Z = Y-q*omega.T-omega*q.T+2*s.diag(*list(q.multiply_elementwise(omega)))
    assert Z == Z.T and Z*q == s.zeros(nloc, 1) and Z != s.zeros(nloc)
    assert not any(Z.diagonal())
    print("Centered matrix on 8 cells: symmetric, zero diagonal, zero mean")


def prepare():
    # Synthetic early and late halves, with an exactly singular moment at (0,8).
    # Testing the algebra of (2),(10),(D), not the mass selection algorithm.
    for b in nodes:
        start, k = b
        sel = s.diag(*[int(i in members[b]) for i in range(n)])
        mask[b] = sel
        half = start, k//2
        weights = s.diag(*[int(start <= i < late[b]) for i in range(n)])
        eta[b] = weights*(coords - one*mean(coords, half).T)
        assert not any(mean(eta[b], b))
        M[b] = coords.T*eta[b]/k
        assert M[b] == M[b].T and M[b].is_positive_semidefinite
        assert (I-M[b]).is_positive_semidefinite
        q[b] = s.zeros(n, 2)
        for i in members[b]:
            q[b][i, :] = (1, -3, 3, -1)[i % 4]*s.Matrix([[1, (i//4+start) % 5-2]])
        assert not any(mean(q[b], b)) and not any(coords.T*q[b])
    assert M[0, 8].rank() == 1
    R, S = M[32, 32]**2, M[48, 16]**2
    assert R*S != S*R
    print("15 nodes: contractions, vanishing moments, singular and noncommuting cases")


def chain(i):
    return [b for b in nodes if i in members[b]]


def success(b, i):
    return int(i >= late[b])


def transition(b, i):
    return I-success(b, i)*M[b]*M[b].T


def connectors(axis):
    # Every column of the identity is a test input. Counting measure is
    # used, so the m_R normalization and the leaf probability give 1/k.
    X = s.diag(*list(coords[:, axis]))
    first, predicted, swapped = [s.zeros(n) for _ in range(3)]
    count = 0
    for b in nodes:
        i = b[0]
        route = chain(i)
        prop = I
        wrong = I
        for a in reversed(route[:route.index(b)]):
            if success(a, i):
                count += 1
                k = a[1]
                o = coords[sum(a)-1, axis]
                D = X - o*s.eye(n)
                scale = s.Rational(k, n)
                v0 = scale*eta[a].T/k
                v1 = (eta[a].T*D-M[a].T*e[axis]*one.T*mask[a])/k
                assert not any(v0*one) and not any(v1*one)
                Y = e[axis]*one.T*mask[a]/k
                L = q[b]*M[b].T*prop*M[a]
                first += L*eta[a].T/k
                swapped += q[b]*M[b].T*wrong*M[a]*eta[a].T/k
                predicted += D*L*v0/scale-L*(v1+M[a].T*Y)
            prop = prop*transition(a, i)
            wrong = transition(a, i)*wrong
    assert first != swapped, "Example has to detect a wrong product order"
    assert X*first-first*X == predicted
    K = first-first.T
    assert K == -K.T and not any(K*one) and any(K)
    assert X*K-K*X == predicted+predicted.T
    print("Coordinate", axis+1, ":", count, "connectors, (D) for every input, zero scalar score")


def energy(axis):
    g = s.Matrix([((13*i+31)**3 % 67)-33 for i in range(n)])
    target, adapted, budget, selected, leaf_cost = [0]*5
    mixed = [0]*4
    for i in range(n):
        x, u, leaf = [s.zeros(2, 1) for _ in range(3)]
        for t, b in enumerate(chain(i)):
            a = success(b, i)
            v = eta[b].T*g/b[1]
            y = e[axis]*mean(g, b)[0]
            child = b[0]+a*b[1]//2, b[1]//2
            delta = e[axis]*mean(g, child)[0]-y
            z = y-x
            mixed[t] += z.dot(delta)
            target += sq(M[b].T*z)
            adapted += sq(M[b].T*u)
            budget += sq(v)
            selected += a*sq(M[b].T*leaf)
            w = (coords[i, axis]-coords[sum(b)-1, axis])*v
            leaf_cost += a*sq(w)
            C = transition(b, i)
            u = C*u+a*M[b]*v
            x = C*x+a*M[b]*M[b].T*y
            old = leaf
            leaf = C*leaf+a*M[b]*w
            assert sq(leaf) <= sq(old)-a*sq(M[b].T*old)+a*sq(w)
            assert sq(C*z+delta) <= sq(z)-a*sq(M[b].T*z)/2+2*z.dot(delta)+3*sq(delta)
    assert mixed == [0]*4
    assert 0 < target <= 12*sq(g)
    assert 0 < adapted <= 2*budget
    assert 0 < selected <= leaf_cost
    print("Coordinate", axis+1, ": (A), sharp (B), (C), increments and leaf-dependent input")


if __name__ == "__main__":
    if not __debug__:
        sys.exit("Do not disable assertions")
    mask, eta, M, q = {}, {}, {}, {}
    centered()
    prepare()
    for a in range(2):
        connectors(a)
        energy(a)
    for depth in (2, 3, 4):
        disk_check(depth)
    print("Exact connector and exit checks passed.", flush=True)
    for script in ("rotating-check.py", "trace-polar-audit.py"):
        file = Path(__file__).parent / "reviews" / script
        subprocess.run([sys.executable, "-B", str(file)], check=True,
                       env=dict(os.environ, OPENBLAS_NUM_THREADS="1"))
