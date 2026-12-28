"""Check Theorem 36 against the full group equations on a common-label link."""
from functools import reduce
from operator import matmul
from sympy import Matrix, eye, diag, zeros
from transport import system, solve, mv


def check():
    h2 = Matrix([[0, 1], [-1, 0]])
    J = diag(h2, -h2, h2, h2)
    I = eye(8)
    tau = diag(eye(4)[:, [2, 3, 0, 1]], 1, -1, 1, -1)
    e, f, ep, fp, c, d, s, r = (I[:, j] for j in range(8))
    assert tau.T*J*tau == -J

    def pairing(x, y):
        return int((x.T*J*y)[0])

    def mask(x):
        return sum((int(u) % 2) << j for j, u in enumerate(x))

    def unpack(m):
        return Matrix([(m >> i) & 1 for i in range(8)])

    def rows(a):
        return tuple(mask(a[i, :]) for i in range(8))

    def paired(v):
        w = tau*v
        assert pairing(v, w) == 0
        assert v.row_join(w).extract([0, 2], [0, 1]).det() == 1
        assert mask(v+w) == 5
        a = (I+v*(J*v).T)*(I-w*(J*w).T)
        assert a.T*J*a == J and a*tau == tau*a
        return a

    def q(x):
        return (x[0]+x[2]+sum(x[j]*x[j+1] for j in range(0, 8, 2))) % 2

    def qn(x):
        a, b = x[0]+x[2], x[1]+x[3]
        return (a+a*b) % 2

    for m in range(256):
        x = unpack(m)
        assert (pairing(x, tau*x)+2*int(q(x)-qn(x))) % 4 == 0
        assert q(tau*x) == q(x)
    print("Half pairing and refinements verified for all 256 lifts with binary coordinates.")

    def run(last):
        v = [e, e+c, e+s, e+c+s, last, last]
        actions = [paired(u)**a for u, a in zip(v, (1, -1, -1, 1, 1, -1))]
        assert reduce(matmul, actions) == I
        for u, a in zip(v, actions):
            assert q(u) == q(tau*u) == qn(u) == 1
            for g in actions:
                assert (a*g-g*a) % 2 == zeros(8)
            for j in range(8):
                x = I[:, j]
                assert q(a*x) == q(x) and qn(a*x) == qn(x)
        # Group of six Hopf fibers in a ball, plus a free pole loop.
        h = list(range(1, 7))
        relators = [h+[i]+[-j for j in h[::-1]]+[-i] for i in h]
        args = (rows(tau), list(map(rows, actions+[I])), relators,
                [[i] for i in h], [7])
        b = Matrix(6, 6, lambda i, j: pairing(v[i], v[j]) % 2)
        assert b*Matrix.ones(6, 1) % 2 == zeros(6, 1)
        counts = [0, 0]
        for t in range(256):
            if mv(args[0], t) != t:
                continue
            alpha = Matrix([pairing(unpack(t), u) for u in v])
            fail = tuple(i+1 for i, x in enumerate(b*alpha) if x % 2)
            w, eqs = system(*args, t)
            result = solve(w, eqs)
            assert bool(fail) == ('contradiction' in result)
            counts[bool(fail)] += 1
            if t == mask(d):
                assert fail == ((5, 6) if last != e else ())
                if fail:
                    print("At d, failed components", *fail)
                    print("Contradiction rows", *result['contradiction'])
            if t == mask(r):
                assert not fail
                witness = (1 << w) | mask(e+s) << 16 | mask(e+c+s) << 24
                assert all((witness & row).bit_count() % 2 == 0 for row in eqs)
        assert sum(counts) == 64
        return tuple(counts)

    print("One-label example, pass/fail from link and group", run(e+r))
    print("Modified last pair, pass/fail from link and group", run(e))


if __name__ in ('__main__', '<run_path>'):
    check()
