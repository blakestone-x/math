#!/usr/bin/env python3
"""Prototype exact continuum Hermite/Schur certificate for one t-cell.

This is research code, not yet a global theorem artifact.  It proves a cell
when every exact 2x2 block-LDL pivot is positive.  The continuum remainder is
included analytically; it is not a Galerkin-only test.
"""

from fractions import Fraction as F
import argparse


def madd(*mats):
    n, m = len(mats[0]), len(mats[0][0])
    return [[sum(A[i][j] for A in mats) for j in range(m)] for i in range(n)]


def mscale(A, c):
    return [[c * x for x in row] for row in A]


def mmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B)))
             for j in range(len(B[0]))] for i in range(len(A))]


def mtrans(A):
    return [list(row) for row in zip(*A)]


def inv2(A):
    det = A[0][0] * A[1][1] - A[0][1] * A[1][0]
    assert A[0][0] > 0 and det > 0
    return [[A[1][1] / det, -A[0][1] / det],
            [-A[1][0] / det, A[0][0] / det]]


def subblock(A, rows, cols):
    return [[A[i][j] for j in cols] for i in rows]


def poly_add(a, b):
    out = [F(0)] * max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    return out


def poly_scale(a, c):
    return [c * x for x in a]


def poly_mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return out


def poly_int01(a):
    return sum(x / F(i + 1) for i, x in enumerate(a))


def reference_matrices(h):
    M = [
        [F(13)*h/35, F(11)*h*h/210, F(9)*h/70, -F(13)*h*h/420],
        [F(11)*h*h/210, h**3/105, F(13)*h*h/420, -h**3/140],
        [F(9)*h/70, F(13)*h*h/420, F(13)*h/35, -F(11)*h*h/210],
        [-F(13)*h*h/420, -h**3/140, -F(11)*h*h/210, h**3/105],
    ]
    K1 = [
        [F(6)/(5*h), F(1,10), -F(6)/(5*h), F(1,10)],
        [F(1,10), F(2)*h/15, -F(1,10), -h/30],
        [-F(6)/(5*h), -F(1,10), F(6)/(5*h), -F(1,10)],
        [F(1,10), -h/30, -F(1,10), F(2)*h/15],
    ]
    K2 = [
        [F(12)/h**3, F(6)/h**2, -F(12)/h**3, F(6)/h**2],
        [F(6)/h**2, F(4)/h, -F(6)/h**2, F(2)/h],
        [-F(12)/h**3, -F(6)/h**2, F(12)/h**3, -F(6)/h**2],
        [F(6)/h**2, F(2)/h, -F(6)/h**2, F(4)/h],
    ]
    S20 = [
        [-F(12)/(5*h), -F(6,5), F(12)/(5*h), -F(1,5)],
        [-F(6,5), -F(4)*h/15, F(1,5), h/15],
        [F(12)/(5*h), F(1,5), -F(12)/(5*h), F(6,5)],
        [-F(1,5), h/15, F(6,5), -F(4)*h/15],
    ]
    return M, K1, K2, S20


def constant_cell_coeff(h, derivative_t, C, pi_lower):
    M, K1, K2, S20 = reference_matrices(h)
    Q = madd(K2, mscale(K1, 2*derivative_t), mscale(M, C))
    # f=-4 derivative_t v''+2 C v.
    FF = madd(mscale(K2, 16*derivative_t*derivative_t),
              mscale(S20, -8*derivative_t*C),
              mscale(M, 4*C*C))
    eta = h*h/(pi_lower*pi_lower)
    gamma = 1 + min(C, F(0))*eta*eta
    assert gamma > 0, ("gamma", h, C, gamma, U, chi)
    correction = mscale(FF, eta*eta/(4*gamma))
    return madd(Q, mscale(correction, -1))


def constant_cell(h, ta, tb, U, target, chi, pi_lower):
    C = ta*ta - 8*tb*(U + (target if chi else 0))
    return constant_cell_coeff(h, ta, C, pi_lower)


def boundary_active_cell_coeff(h, derivative_t, mass_coefficient,
                               potential_t, pi_lower):
    """Left boundary cell on [0,h], returning the active right-node block."""
    # q-coordinate polynomials for active right value and right slope.
    B0 = [[F(0), F(0), F(3), F(-2)],
          [F(0), F(0), -h, h]]
    B2 = [[F(6)/h**2, -F(12)/h**2],
          [-F(2)/h, F(6)/h]]
    # Pad B2 polynomial lists and form exact q-polynomial f.  Since B0/q^2
    # is polynomial, the singular coefficient is removed exactly.
    f = []
    for b0, b2 in zip(B0, B2):
        b0q2 = b0[2:]
        term = poly_add(poly_scale(b2, -4*derivative_t),
                        poly_scale(b0, 2*mass_coefficient))
        term = poly_add(term, poly_scale(b0q2, -16*potential_t/h**2))
        f.append(term)
    FF = [[h*poly_int01(poly_mul(f[i], f[j])) for j in range(2)]
          for i in range(2)]

    M, K1, K2, _ = reference_matrices(h)
    active = [2, 3]
    Q = madd(subblock(K2, active, active),
             mscale(subblock(K1, active, active), 2*derivative_t),
             mscale(subblock(M, active, active), mass_coefficient))
    # Z_ij=int B_i B_j/z^2 on the active right-node functions.
    Z = [[F(4)/(5*h), -F(3,20)], [-F(3,20), h/F(30)]]
    Q = madd(Q, mscale(Z, -8*potential_t))
    eta = h*h/(pi_lower*pi_lower)
    gamma = 1 - F(4,3)*potential_t*h*h
    if mass_coefficient < 0:
        gamma += mass_coefficient*eta*eta
    assert gamma > 0
    return madd(Q, mscale(FF, -eta*eta/(4*gamma)))


def boundary_active_cell(h, ta, tb, pi_lower):
    return boundary_active_cell_coeff(h, ta, ta*ta, tb, pi_lower)


def central_upper(x, b):
    d, u = F(1,2)-x, x*(1-x)
    return ((2-b)/8 + (1+F(5,2)*b)*d*d)/(u*u)


def potential_upper(x, phase, ra, rb, ba, bb):
    assert 0 < x <= F(1,2)
    outer = 1/(x*x)
    Cmax = rb*rb*(1-rb)**3
    free = Cmax*Cmax/(x*(1-x))**6
    central = max(central_upper(x, ba), central_upper(x, bb))
    if phase == "outer": return outer
    if phase == "outer_to_free":
        free_at_ra = Cmax*Cmax/(ra*(1-ra))**6
        return max(outer, free_at_ra)
    if phase == "free_or_central": return max(free, central)
    assert phase == "central"
    return central


def make_nodes(n, rb, sb):
    pts = {F(i, n) for i in range(n+1)}
    pts.update({rb, sb, F(1,3), F(1,2), F(2,3), 1-sb, 1-rb})
    return sorted(pts)


def assemble_blocks(n, ta, tb, target, tangent_tau=None):
    assert 1 <= ta <= tb
    pi_lower = F(314159, 100000)
    ra, rb = F(17310783, 10**8), F(17310785, 10**8)
    sb = F(1874016010, 10**10)
    ba, bb = F(155969842, 10**8), F(155969843, 10**8)
    nodes = make_nodes(n, rb, sb)
    blocks = len(nodes)-2
    diag = [[[F(0),F(0)],[F(0),F(0)]] for _ in range(blocks)]
    off = []

    for j, (left, right) in enumerate(zip(nodes[:-1], nodes[1:])):
        h = right-left
        if j == 0:
            if tangent_tau is None:
                wall = boundary_active_cell(h, ta, tb, pi_lower)
            else:
                assert ta == tb
                mass = 2*tangent_tau*ta-tangent_tau*tangent_tau
                wall = boundary_active_cell_coeff(
                    h, ta, mass, ta, pi_lower)
            diag[0] = madd(diag[0], wall)
            continue
        if j == len(nodes)-2:
            if tangent_tau is None:
                R = boundary_active_cell(h, ta, tb, pi_lower)
            else:
                assert ta == tb
                mass = 2*tangent_tau*ta-tangent_tau*tangent_tau
                R = boundary_active_cell_coeff(h, ta, mass, ta, pi_lower)
            D = [[F(1),F(0)],[F(0),F(-1)]]
            diag[-1] = madd(diag[-1], mmul(mmul(D,R),D))
            continue

        xleft = left if right <= F(1,2) else 1-right
        xright = right if right <= F(1,2) else 1-left
        if xright <= ra:
            phase = "outer"
        elif xright <= rb:
            phase = "outer_to_free"
        elif xright <= sb:
            phase = "free_or_central"
        else:
            phase = "central"
        U = potential_upper(xleft, phase, ra, rb, ba, bb)
        chi = left >= F(1,3) and right <= F(2,3)
        if tangent_tau is None:
            L = constant_cell(h, ta, tb, U, target, chi, pi_lower)
        else:
            assert ta == tb
            W = U + (target if chi else 0)
            C = (2*tangent_tau-8*W)*ta-tangent_tau*tangent_tau
            L = constant_cell_coeff(h, ta, C, pi_lower)
        li, ri = j-1, j
        diag[li] = madd(diag[li], subblock(L,[0,1],[0,1]))
        diag[ri] = madd(diag[ri], subblock(L,[2,3],[2,3]))
        off.append((li, subblock(L,[0,1],[2,3])))

    offmap = {i:B for i,B in off}
    assert set(offmap) == set(range(blocks-1))
    return nodes, diag, offmap


def certify(n, ta, tb, target):
    nodes, diag, offmap = assemble_blocks(n, ta, tb, target)
    blocks = len(diag)
    S = diag[0]
    min_float_det = float(S[0][0]*S[1][1]-S[0][1]*S[1][0])
    for i in range(blocks-1):
        invS = inv2(S)
        B = offmap[i]
        S = madd(diag[i+1], mscale(mmul(mmul(mtrans(B),invS),B), -1))
        det = S[0][0]*S[1][1]-S[0][1]*S[1][0]
        assert S[0][0] > 0 and det > 0
        min_float_det = min(min_float_det, float(det))
    return len(nodes)-1, min_float_det


def parse_fraction(text):
    return F(text)


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=320)
    ap.add_argument("--t-left", type=parse_fraction, default=F(15090611,500000))
    ap.add_argument("--t-right", type=parse_fraction, default=F(15090611,500000))
    ap.add_argument("--target", type=parse_fraction, default=F(37,10))
    args = ap.parse_args()
    cells, margin = certify(args.n, args.t_left, args.t_right, args.target)
    print("PASS exact continuum Hermite/Schur cell certificate")
    print("spatial cells", cells, "t cell", args.t_left, args.t_right,
          "target", args.target)
    print("minimum diagnostic block determinant", margin)
