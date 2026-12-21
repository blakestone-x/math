#!/usr/bin/env python3
"""Local checks for the moving-square construction, using only Python 3.

Run: python3 check_costs.py
Exact section: formal polynomial identities, rational geometric majorants,
handoff area arithmetic, and scaling. These use the proposed geometry and
clock as hypotheses. Floating point section: local finite differences and
quadrature of individual moving squares. Neither section solves the heat
equation or verifies the global space-time packing.
"""
from fractions import Fraction as F
from math import exp, fsum, isclose

EPS = F(1, 1024)
GAMMA = F(3, 4)


def check(ok, message):
    if not ok:
        raise AssertionError(message)


# Sparse integer polynomials in the coordinates, velocity and cutoff jet.
# Distinct mixed derivatives are identified by equality of mixed partials.
def add(*polys):
    out = {}
    for p in polys:
        for key, coef in p.items():
            out[key] = out.get(key, 0) + coef
    return {key: coef for key, coef in out.items() if coef}


def term(*names, sign=1):
    return {tuple(sorted(names)): sign}


def mul(p, q):
    return add(*(term(*a, *b, sign=m*n) for a, m in p.items() for b, n in q.items()))


def neg(p):
    return {k: -v for k, v in p.items()}


def diff(p, axis):
    """Product rule. x,y are comoving coordinates, a,b the translation speed."""
    rules = {"x": {"x": "", "q": "qx", "qx": "qxx", "qy": "qxy"},
             "y": {"y": "", "q": "qy", "qx": "qxy", "qy": "qyy"}}
    pieces = []
    for mon, coef in p.items():
        for i, name in enumerate(mon):
            if name in rules[axis]:
                new = rules[axis][name]
                factors = mon[:i] + mon[i+1:] + ((new,) if new else ())
                pieces.append(term(*factors, sign=coef))
    return add(*pieces)


def check_identities():
    ell = add(term("b", "x"), term("a", "y", sign=-1))
    psi = mul(ell, term("q"))
    ux, uy = neg(diff(psi, "y")), diff(psi, "x")
    check(ux == add(term("a", "q"), neg(mul(ell, term("qy")))), "first velocity")
    check(uy == add(term("b", "q"), mul(ell, term("qx"))), "second velocity")
    check(not add(diff(ux, "x"), diff(uy, "y")), "divergence")
    # Check all four spatial derivatives against the independent product formula.
    for i, (u, vel, perp, sign) in enumerate(((ux, "a", "y", -1), (uy, "b", "x", 1))):
        for axis, lv, ls in (("x", "b", 1), ("y", "a", -1)):
            rhs = add(term(vel, "q"+axis), term(lv, "q"+perp, sign=ls*sign),
                      mul(ell, term("q"+"".join(sorted(axis+perp)), sign=sign)))
            check(diff(u, axis) == rhs, f"gradient entry {i},{axis}")
    # On the support of grad M: q=1 and qx=qy=0. Else grad M=0.
    mat = add(term("a", "mx", sign=-1), term("b", "my", sign=-1),
              mul(ux, term("mx")), mul(uy, term("my")))
    core = add(*(term(*(v for v in mon if v != "q"), sign=coef)
                 for mon, coef in mat.items() if "qx" not in mon and "qy" not in mon))
    check(not core, "material derivative of a translating mask")
    print("EXACT  velocity, four gradient entries, divergence and mask transport")


def packet_caps():
    # If r=min(t,1-t), y=1/r >= 2, h=step(t), then
    # h(1-h)<=exp(2-y), |h'|<=2 y^2 exp(2-y),
    # |h''|<=(4 y^4+2 y^3) exp(2-y). For j>=2 the maximum of
    # y^j exp(2-y) is j^j exp(2-j)<=j^j. No quadrature is needed.
    d1, d2 = 2*2**2, 4*4**4 + 2*3**3
    # Each velocity cutoff derivative costs 4/g. For unit velocity
    # |ell|<=s and |ell_i|<=1, so each Hessian entry of ell*q costs
    # <=(2*4*d1+16*max(d2,d1**2))*s/g^2. Four entries on area <=2sg.
    entry = 2*4*d1 + 16*max(d2, d1**2)
    # Mask: two first derivatives each <=d1/g on area <=8sg.
    return 2*4*entry**2, 8*2*d1**2


def check_majorants():
    # Divide packet cost by s to account for packets per horizontal length.
    # Collar area O(s*g); gradients O(s/g^2) for u, O(1/g) for M.
    u_power = 1+GAMMA + 2*(1-2*GAMMA) - 1
    m_power = 1+GAMMA - 2*GAMMA - 1
    seam_power = 1+GAMMA - 2
    check((u_power, m_power, seam_power) == (F(-1, 4), F(-3, 4), F(-1, 4)),
          "exponents after normalization")
    # Raising to the fourth power proves these rational majorants for
    # the geometric ratios. They bound even the infinite sums.
    a, b = F(27, 32), F(3, 5)
    check(F(1, 2) < a**4 < 1 and F(1, 8) < b**4 < 1, "geometric ratios")
    base_u, base_m = EPS**-3/(1-a), EPS**-1/(1-b)
    # g_(2s) <= 2*g_s. A square of side d loses at most 8*d*g
    # of unit-mask area. Compare children and parent to their common
    # full square, even if the edge strips overlap.
    seam_coeff = 4*8 + 8*2*2
    check(seam_coeff == 64 and 4*EPS < 1, "seam and core geometry")
    load = (1-4*EPS)**2/16
    seams = 2*F(seam_coeff, 64)*EPS/(1-a)
    check(load-seams > F(49, 1000), "positive load after both seam sums")
    uc, mc = packet_caps()
    print(f"EXACT  unit-speed gradient cost <= {uc}*(s/g)^3, mask <= {mc}*s/g")
    print("EXACT  sum(s^2/g^3) <=", base_u, "and sum(1/g) <=", base_m,
          "(before fixed factors)")
    print("EXACT  load >=", load, "two-sided seam loss <=", seams,
          "net >=", load-seams, "> 49/1000")


def check_scaling():
    # Exact discrete examples of the general counting and change of units.
    # The dimensionless period is R/H^2. A station frequency 1 in wall
    # units corresponds to harmonic R, hence angular frequency 2*pi*H^2.
    for aspect, m in ((F(1), 3), (F(7, 5), 5), (F(1, 11), 1)):
        prev = None
        for depth in range(17):
            R = 2**depth
            W = 16*m*R
            H = W/aspect
            period = R/H**2
            check(H >= 48*R and W/H == aspect, "aspect ratio")
            for k in range(depth):
                s = 2**k
                check(W % (32*s) == R % (2*s) == 0, "integral counts")
                events = (W//(32*s))*(R//(2*s))
                check(F(events, W*R) == F(1, 64*s*s), "one-sided event density")
            # Gradient multipliers H^2 for u and H for T. Normalized
            # horizontal and time averages cancel; vertical measure gives 1/H.
            power, flux = (H**2)**2/H, H**2/H
            hz, width = R/period, 1/H
            check(hz**3 == power**2 and width**3*power == 1, "band units")
            values = (power, flux, hz, width)
            if prev:
                check(tuple(x/y for x, y in zip(values, prev)) == (8, 2, 4, F(1, 2)),
                      "dyadic scale factors")
            prev = values
    print("EXACT  dyadic factors: power 8, flux 2, frequency 4, layer width 1/2")
    print("       These are scales, not computed fluxes or Fourier amplitudes.")


def step(t):
    """Flat step and its two derivatives, evaluated without overflowing exp."""
    if t <= 0:
        return 0., 0., 0.
    if t >= 1:
        return 1., 0., 0.
    r = min(t, 1-t)
    if r < 1/800:  # both derivatives round to zero in binary64
        return float(t > .5), 0., 0.
    e = exp(1/(1-r) - 1/r)
    h = e/(1+e)
    d = 1/r**2 + 1/(1-r)**2
    dd = -2/r**3 + 2/(1-r)**3
    dh = h*(1-h)*d
    ddh = h*(1-h)*(dd+(1-2*h)*d*d)
    return (h, dh, ddh) if t <= .5 else (1-h, dh, -ddh)


def local(s, x, y, a, b):
    g = float(EPS)*s**.75

    def axis(z, w):
        # w=g/4 for velocity and w=g for mask. Opposite cutoff is one.
        h, dh, ddh = step((s/2-abs(z))/w - 1)
        return h, (1 if z < 0 else -1)*dh/w, ddh/w**2

    p, px, pxx = axis(x, g/4)
    q, qy, qyy = axis(y, g/4)
    ell = b*x-a*y
    psi = ell*p*q
    u, v = a*p*q-ell*p*qy, b*p*q+ell*px*q
    ux = a*px*q-b*p*qy-ell*px*qy
    uy = 2*a*p*qy-ell*p*qyy
    vx = 2*b*px*q+ell*pxx*q
    vy = b*p*qy-a*px*q+ell*px*qy
    f, fx, _ = axis(x, g)
    h, hy, _ = axis(y, g)
    mat = (u-a)*fx*h+(v-b)*f*hy
    return psi, u, v, ux, uy, vx, vy, mat


def check_differences():
    worst, points = 0., 0
    for s in (1, 4, 64):
        g = float(EPS)*s**.75
        dt = 1e-5*g
        a, b = -.81, 1.37
        coords = [0., -.14*s] + [sign*(s/2-d*g) for sign in (-1, 1)
                                for d in (-.1, .1, .31, .375, .42, .7, 1.4, 1.7, 2.5)]
        for x in coords:
            for y in coords:
                def f(dx, dy):
                    return local(s, x+dx, y+dy, a, b)
                _, u, v, ux, uy, vx, vy, mat = f(0, 0)
                check(mat == 0 and abs(ux+vy) < 1e-12*s/g**2, "local cancellation")
                dx = [(l-r)/(2*dt) for l, r in zip(f(dt, 0), f(-dt, 0))]
                dy = [(l-r)/(2*dt) for l, r in zip(f(0, dt), f(0, -dt))]
                err = [abs(-dy[0]-u)*g/s, abs(dx[0]-v)*g/s]
                err.extend(abs(l-r)*g**2/s for l, r in
                           zip((dx[1], dy[1], dx[2], dy[2]), (ux, uy, vx, vy)))
                worst = max(worst, *err)
                points += 1
    check(worst < 2e-5, "scaled finite difference discrepancy")
    print(f"FLOAT  {points} local samples, largest scaled finite-difference error {worst:.3g}")


def moments(s, w, n):
    # For q=step((s/2-|x|)/w-1), compute integrals of the squares of
    # derivatives j=0,1,2 of q and x*q. Integrate core exactly and sample
    # each transition in local coordinates, even at tiny relative widths.
    c = s/2-2*w
    core = (2*c, 0., 0., 2*c**3/3, 2*c, 0.)
    samples = []
    for i in range(n+1):
        t = i/n
        q, qp, qpp = step(t)
        x = s/2-w*(1+t)
        qp, qpp = -qp/w, qpp/w**2
        jet = (q, qp, qpp, x*q, q+x*qp, 2*qp+x*qpp)
        weight = 1 if i in (0, n) else 4 if i % 2 else 2
        samples.append([weight*v*v for v in jet])
    return tuple(v + (2*w/(3*n))*fsum(col) for v, col in zip(core, zip(*samples)))


def ratios(s, n):
    g = float(EPS)*s**.75
    b0, b1, b2, a0, a1, a2 = moments(s, g/4, n)
    # Unit vertical translation. Integral |D^2(x*q(x)*q(y))|_F^2.
    # Symmetry and odd parity give the same cost times |V|^2 for general V.
    grad_u = a2*b0 + 2*a1*b1 + a0*b2
    m0, m1 = moments(s, g, n)[:2]
    grad_mask = 2*m0*m1
    return grad_u*g**3/s**3, grad_mask*g/s


def check_integrals():
    print("FLOAT  isolated packet energies (unit speed), composite Simpson rule")
    print("       k       int|grad u|^2 * (g/s)^3       int|grad M|^2 * g/s")
    for k in (0, 1, 4, 12, 24, 40):
        coarse, fine = (ratios(2**k, n) for n in (256, 512))
        check(all(isclose(x, y, rel_tol=2e-8) and y > 0 for x, y in zip(coarse, fine)),
              "quadrature refinement")
        check(all(y <= cap for y, cap in zip(fine, packet_caps())), "pointwise majorants")
        print(f"      {k:2d}       {fine[0]:19.8f}           {fine[1]:14.8f}")
    # This determines only the numerical cost of the speed profile, not a
    # uniform-in-depth proof. Each .1*s travel has speed 10*(distance/s)*step'.
    def integral(n):
        return fsum((4 if i % 2 else 2)*step(i/n)[1]**2 for i in range(1, n))/(3*n)
    check(isclose(integral(256), integral(512), rel_tol=2e-8), "speed profile")
    print(f"FLOAT  integral of squared unit step derivative {integral(512):.10f}")


if __name__ == "__main__":
    check_identities()
    check_majorants()
    check_scaling()
    check_differences()
    check_integrals()
    print("PASS   local identities and diagnostics only")
