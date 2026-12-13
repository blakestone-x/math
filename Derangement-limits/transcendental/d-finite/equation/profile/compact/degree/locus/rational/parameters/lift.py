"""Lift the unique possible double parameter using integer modular rings."""

from hashlib import sha256
from pathlib import Path
import sys

from flint import fmpz, fmpz_mat, fmpz_mod_poly_ctx

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check as c

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

P = 173
SEED = (157, 49, 154, 29)


def adjugate(A):
    n = A.nrows()
    result = fmpz_mat([[(-1)**(i+j) * fmpz_mat([
        [A[r, s] for s in range(n) if s != i] for r in range(n) if r != j
    ]).det() for j in range(n)] for i in range(n)])
    assert (A*result).tolist() == [[A.det()*int(i == j) for i in range(n)]
                                  for j in range(n)]
    return result


def equations(vec, ctx, Q):
    b, d, u, v = vec
    # Power residues in z modulo z^2+bz+d.
    e, f = 1, 0
    r = []
    mod = ctx.modulus()
    for _ in range(28):
        r.append((e, f))
        e, f = (-d*f) % mod, (e-b*f) % mod
    rows = []
    T = ctx.gen()
    for i in range(3):
        # The variable here is s = t-i. Reduce, then replace s by t-i.
        poly = T**2 + (u+2*i)*T + (v+i*u+i*i)
        pair = [ctx([]), ctx([])]
        for (a, h), q in zip(r, Q):
            y = q % poly
            pair[0] += a*y
            pair[1] += h*y
        rows.append([y-i*y[1] for y in pair])
    out = []
    poly = T**2 + u*T + v
    for (a, h), (j, k) in zip(rows, rows[1:]):
        y = (a*(j-b*k)+d*h*k) % poly
        out += [fmpz(int(y[0])), fmpz(int(y[1]))]
    return out


def lift(target):
    vec = list(map(fmpz, SEED))
    n = 1
    while n < target:
        h = fmpz(P)**n
        m = fmpz(P)**min(2*n, target)
        ctx = fmpz_mod_poly_ctx(m)
        Q = [ctx(list(q)) for q in c.Q]
        z = equations(vec, ctx, Q)
        assert all(x % h == 0 for x in z)
        J = []
        for i in range(4):
            temp = vec[:]
            temp[i] += h
            values = equations(temp, ctx, Q)
            assert all(x % h == 0 for x in values)
            J.append([(a-b)//h for a, b in zip(values, z)])
        jac = fmpz_mat(J).transpose()
        if n == 1:
            print("Jacobian mod 173", [[int(x % P) for x in row] for row in jac.tolist()])
            print("determinant mod 173", jac.det() % P)
            assert jac.det() % P
        den = jac.det()
        inv = adjugate(jac)
        correction = inv * fmpz_mat(4, 1, z)
        mul = pow(den, -1, m)
        vec = [(x-mul*correction[i, 0]) % m for i, x in enumerate(vec)]
        n = min(2*n, target)
        print("precision", n, flush=True)
    assert not any(equations(vec, ctx, Q))
    return vec


if __name__ == "__main__":
    c.inputs(sys.argv[1])
    c.setup(P)
    D = c.X**2 + SEED[2]*c.X + SEED[3]
    assert not D.roots() and c.g.gcd(D) == c.gs.gcd(D) == 1
    K = c.X**2 + SEED[0]*c.X + SEED[1]
    assert K == (c.X-162)*(c.X-27) and K.gcd(c.symbol) == 1
    assert sum(q*pow(162, j, P) for j, q in enumerate(c.s)) % D == 69*c.X+58
    n = 4096
    z = lift(n)
    print("low digits mod 173^4", [int(a % P**4) for a in z])
    raw = b"".join(int(a).to_bytes(4096, "big") for a in z)
    print("four 4096-byte big-endian coordinates", sha256(raw).hexdigest())
    M = fmpz(P)**n
    for name, U, V in [("filter", *z[:2]), ("parameter", *z[2:])]:
        L = fmpz_mat([[1, U, V], [0, M, 0], [0, 0, M]])
        B = L.lll()
        assert abs(B.det()) == M*M
        for a, b, d in B.tolist():
            assert (b-U*a) % M == (d-V*a) % M == 0
        C = adjugate(B)
        norm = max(sum(abs(C[i, j]) for i in range(3)) for j in range(3))
        print(name, "lower bound digits", len(str(M*M//norm)))
        assert norm*10**6000 < M*M
        print("height exceeds 10^6000")
