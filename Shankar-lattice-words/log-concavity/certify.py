"""Exact differential and shift certificates for the unrestricted counts."""
from operator_data import R
from minrec import Q
from fractions import Fraction
from unc import lead
from rec import P
import sympy as S
u, z = S.symbols('u z')
A, B, C, D = (S.Poly(x, u, z) for x in ((1 - u) ** 2 - 4 * z, (u - z) ** 2 - 4 * z * u * u, u - 2 * u * u - z, u - u * u - 2 * z))

def co(p):
    return [int(x) for x in p.all_coeffs()[::-1]]

def pre(e, f, d):
    T = A ** e * B ** f
    H = C * D * T
    der = 2 * (C * D).diff(z) * T - T.diff(z) * C * D
    U = S.Poly(u * (3 * u - 1) ** (1 - e) * (3 * z - u) ** (1 - f), u, z)
    Y = []
    for n in range(d + 1):
        Y.append(U * H ** (d - n) * 2 ** (d - n) * T)
        U = (U.diff(z) * H * 2 - U * (der + 2 * n * H.diff(z))) * S.Poly(z, u, z)
    K = C * D * T.diff(u) - 2 * d * H.diff(u)
    return (H, K, Y)

def ev(p, z0):
    return co(p.eval(z, z0))

def eliminate(h, k, y):
    """Remove columns 1..m by forward elimination on the same rows.

    q[j]/scale[j] is the multiplier of column j. The output consists
    of the remaining r+1 rows scaled by the final denominator.
    """
    m = len(y) - len(k) - 1
    r = len(k)
    assert len(h) == r + 1
    q = [0]
    scale = [1]
    for j in range(1, m + 1):
        den = 2 * j * h[0]
        v = scale[-1] * y[j] - sum(((2 * (j - l) * h[l] + k[l - 1]) * q[j - l] * (scale[-1] // scale[j - l]) for l in range(1, min(r, j) + 1)))
        q.append(v)
        scale.append(scale[-1] * den)
    return [y[0] * scale[m]] + [y[j] * scale[m] - sum(((2 * (j - l) * h[l] + k[l - 1]) * q[j - l] * (scale[m] // scale[j - l]) for l in range(j - m, r + 1))) for j in range(m + 1, m + r + 1)]

if not __debug__:
    raise RuntimeError("Enable assertions to run this certificate")


def value(row, t):
    return sum(c * t**i for i, c in enumerate(row))


def telescope(e, f):
    H,K,terms = pre(e,f,6)
    Y = sum(S.Poly(value(R[j],z),u,z)*terms[j] for j in range(7))
    r = H.degree(u)
    m = 6*r
    assert r <= 8 and K.degree(u) < r and Y.degree(u) <= m+r
    assert H.degree(z) <= 5 and K.degree(z) <= 5 and Y.degree(z) <= 49
    nonzero = False
    for t in range(2, 302):
        h = ev(H,t)
        k = ev(K,t)
        y = ev(Y,t)
        assert h[0] and len(h)==r+1
        k += [0]*(r-len(k))
        y += [0]*(m+r+1-len(y))
        col = eliminate(h, k, [0]+k+[0]*m)
        rhs = eliminate(h, k, y)
        if any(col):
            nonzero = True
            s = next(i for i,v in enumerate(col) if v)
            assert all(x*col[s] == y*rhs[s] for x,y in zip(rhs,col))
        else:
            assert not any(rhs)
    print(f"Radicals {e},{f} verified at 300 points, generic rank {m+int(nonzero)}.")


def shift_reduction():
    assert len(R) == 7 and all(len(r) == 16 for r in R)
    assert len(Q) == 6 and all(len(q) == 10 for q in Q)
    assert len(P) == 7 and all(len(p) == 7 for p in P)
    assert min(Q[5]) > 0
    L = list(zip(*R))
    assert S.Poly(value(L[0], z+1) + 15*z*(z-2)*(z-1)*(z+1)**2*(2*z+1), z).is_zero
    a = lead(14)
    for n in range(15):
        assert sum(value(row, n+1-i)*a[n-i] for i, row in enumerate(L) if i <= n) == 0
    for n in range(10):
        assert sum(value(q, n)*a[n+i] for i, q in enumerate(Q)) == 0
    for n in range(110):
        ode = [value(row,n+16-i) for i,row in reversed(list(enumerate(L)))]
        for co in (ode, [value(p,n) for p in P]):
            for j in range(len(co)-6, -1, -1):
                c = Fraction(co[j+5],value(Q[5],n+j))
                for i in range(6):
                    co[i+j] -= value(Q[i],n+j)*c
            assert not any(co)
    print("Initial terms, indicial polynomial and both shift identities verified.")


if __name__ == "__main__":
    shift_reduction()
    for e in range(2):
        for f in range(2):
            telescope(e, f)
