"""Integer polynomial identities in endpoint jets, literal cyclic convention."""
from itertools import product


def residues(m, a, b):
    # Multiaffine quotient: a monomial is the mask of its variables.
    F = {0: 1}

    def factor(terms):
        # Multiply by (1 + sum coeff * monomial) modulo every x_i^2.
        out = F.copy()
        for s, u in F.items():
            for t, v in terms:
                if not s & t:
                    out[s | t] = out.get(s | t, 0) + u*v
        return out

    F = factor([(1, a)])
    F = factor([(1 << (m-1), a)])  # intentional repeat when m=1
    F = factor([((1 << m)-1, b)])
    for i in range(m):
        x = 1 << i
        F = factor([(x, 1)])  # geometric factor
        terms = [(x, b)]
        for j in (i-1, i+1):
            if 0 <= j < m:
                terms += [(s | (1 << j), -v) for s, v in terms]
        F = factor(terms)
    return F


# Each identity has degree at most 9 in each input, so the grid suffices.
for a, b in product(range(-5, 5), repeat=2):
    c = 1+a+b
    row = [residues(m, a, b) for m in range(1, 6)]
    r1, r2, r3, r4, r5 = [coeff[(1 << m)-1] for m, coeff in enumerate(row, 1)]
    R = row[2]
    assert (R[0], R[1], R[4], R[5]) == (1, c, c, c*c)
    assert (R[2], R[3], R[6]) == (1+b, (1+b)*c-2*b, (1+b)*c-2*b)
    assert R[2]*r3-R[3]**2 == 2*b*(1-b)
    assert r1 == 2*c-1 and r2 == c*c-b
    assert r3 == (1+b)*c*c-4*b*c+2*b
    assert r4 == c*c+b*(1-2*c)+b*b*(c-2)**2
    assert r5 == c*c+b*(1-2*c)+b*b*(2*c-c*c)+b**3*(c-2)**2
    A, B, E = r1-2*r2+r3, r2-2*r3+r4, r3-2*r4+r5
    assert A == b*(c-2)**2-(c-1)**2
    assert B == b*(c-2)*(b*(c-2)-2*(c-1))
    assert E == b*(B-A)
    assert A*E-B*B == -b*(b*(c-2)-(c-1)**2)**2
    det = r1*r3*r5 + 2*r2*r3*r4 - r3**3 - r1*r4**2 - r2**2*r5
    assert det == ((b-c)**2+b)*(A*E-B*B)
    if c == 1:
        assert row[0][0] == row[0][1] == 1
        assert [row[1][i] for i in range(4)] == [1, 1, 1, 1-b]
        assert R[2] == 1+b and R[3] == R[6] == r3 == 1-b
        assert r3 == (1-b)**2 + b*(1-b)
    if b == 0:
        assert r1*r3-r2**2 == -c*c*(c-1)**2
print("PASS: 100-point exact jet grid; cyclic residues through N=8.")
print("PASS: mixed quadratic, difference compression and full Hankel determinant.")
