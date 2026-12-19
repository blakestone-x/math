"""Replay two finite-gap examples from sharp_many.md.

Python 3.11+, mpmath 1.3.0. Run 'python3 finite.py > trials.json'.
The width solve uses 12-point Gauss-Legendre quadrature in z, with a
cancellation-safe integrand and analytic endpoint derivatives. The independent
24-point calculation integrates original occupations and energy moments in E.
Outputs are numerical examples. No floating-point residual proves exact balance.
"""

import json
from mpmath import mp


def design(m, e):
    """Return states and signed leading currents in increasing slope order."""
    assert m in (3, 4)
    p, q = m - 2, 2
    H = ["H" + str(i) for i in range(p+1)]
    C = ["C" + str(j) for j in range(q+1)]
    s = {x: i*e for i, x in enumerate(H)}
    s.update({x: 1-j*e for j, x in enumerate(C)})
    gamma = 1 if m == 3 else m**6
    r = {"H0": mp.zero, "H1": e**4 if m == 3 else e**2,
         "C0": mp.zero, "C1": gamma*e**2, "C2": -gamma*e**2}

    def z(x, y):
        return (r[x]-r[y])/(s[y]-s[x])

    current = {(x, y): s[y]-s[x] for x in H for y in C}
    if m == 3:
        U = -3*e**3*(1-e)/(z("H1","C1")+e**3)
        R = 3-6*e+U
        current["H1","C1"] += U
        current["H0","C1"] += e**3*R/z("H0","C1")
        current["H0","H1"] = R
        R1 = sum(current[x,"C1"] for x in H)
        R2 = sum(current[x,"C2"] for x in H)
        M1 = sum(current[x,"C1"]*z(x,"C1") for x in H)
        Y = (M1-e*R1)/(3*e)
        current["C2","C1"] = Y
        current["C1","C0"] = R1+Y
        current["C2","C0"] = R2-Y
    else:
        r["H2"] = -e**2
        # Both groups have two probes, with local B_1 = 1/3.
        alpha = 1-e
        L = 3*(alpha-e)-alpha
        D = 3*(alpha-2*e)+alpha
        for group, reverse in ((H,False),(C,True)):
            for i,j,value in ((0,1,L),(0,2,D),(1,2,-alpha)):
                u, v = group[i], group[j]
                current[(v,u) if reverse else (u,v)] = value

    centers = {a: z(*a) for a in current}
    probes = H[1:]+C[1:]
    variable = [(x,y) for u in probes for x,y in (("H0",u),(u,"C0"))]
    assert len(set(centers.values())) == len(current)
    assert all(s[y] > s[x] and current[x,y] for x,y in current)
    return s, r, current, centers, probes, variable


def quadrature(n):
    nodes, weights = mp.gauss_quadrature(n, "legendre")
    return [((node+1)/2, w/2) for node,w in zip(nodes,weights)]


def trial(m, e, t):
    hot, cold = mp.mpf(2), mp.mpf(1)
    v = mp.findroot(lambda a: a*mp.tanh(a/2)-3, 3)
    E0, V = hot*v, (hot-cold)*v
    g = 1/cold-1/hot
    h = 1/(hot*g)

    def w(x):
        return mp.exp(x)/(1+mp.exp(x))**2

    K = 9*hot*(hot-cold)**2*v**3*w(v)/(8*cold)
    s, r, q, center, probes, variable = design(m, e)
    beta = {x: g*(h+s[x]) for x in s}
    mu = {x: E0-(v+r[x])/beta[x] for x in s}
    mu["H0"], mu["C0"] = mp.zero, V
    d = {(x,y): s[y]-s[x] for x,y in q}
    X = {a: v+(h+s[a[0]])*center[a]+r[a[0]] for a in q}
    c = {a: mp.sqrt(2*abs(q[a])/(d[a]*w(X[a]))) for a in q}
    c0 = c.copy()
    B = sum(mp.sqrt(d[a]/w(X[a]))*abs(q[a])**mp.mpf("1.5") for a in q)
    J0 = sum(q[x,y] for x,y in q if x == "H0")
    predicted = J0**3/(B**2*w(v))

    def node_sums(values):
        net = dict.fromkeys(s,mp.zero)
        for (x,y), val in values.items():
            net[x] += val
            net[y] -= val
        return net

    leading_J = node_sums(q)
    leading_M = node_sums({a: q[a]*center[a] for a in q})
    assert max(abs(leading_J[u])+abs(leading_M[u]) for u in probes) < mp.mpf("1e-78")

    # Work in z, dividing all current equations by t^2.
    solve_rule = quadrature(12)

    def density(a, displacement):
        x = X[a]+(h+s[a[0]])*displacement
        affinity = d[a]*displacement
        return mp.exp(x)*mp.expm1(affinity)/((1+mp.exp(x))*(1+mp.exp(x+affinity)))

    def moments():
        I, Z = {}, {}
        for a in q:
            signed_width = mp.sign(q[a])*t*c[a]
            I[a] = Z[a] = mp.zero
            for node, weight in solve_rule:
                dz = node*signed_width
                contribution = weight*density(a, dz)*c[a]/t
                I[a] += contribution
                Z[a] += contribution*(center[a]+dz)
        return I, Z

    for step in range(12):
        I, Z = moments()
        nj, nz = node_sums(I), node_sums(Z)
        residual = mp.matrix([value for u in probes for value in (nj[u],nz[u])])
        solve_error = mp.norm(residual,mp.inf)
        if solve_error < mp.mpf("1e-73"):
            break
        jac = mp.matrix(2*m)
        for j, a in enumerate(variable):
            dz = mp.sign(q[a])*t*c[a]
            # For a band to the left, increasing c moves the lower endpoint left.
            slope = density(a, dz)/t
            for i, u in enumerate(probes):
                sign = int(a[0] == u)-int(a[1] == u)
                jac[2*i,j] = sign*slope
                jac[2*i+1,j] = sign*slope*(center[a]+dz)
        correction = mp.lu_solve(jac,-residual)
        for a, dc in zip(variable,correction):
            c[a] += dc
        assert min(c.values()) > 0
    else:
        raise ArithmeticError("Width iteration failed to converge")

    # Convert to physical energy and independently integrate the actual bands.
    windows = {}
    for a in q:
        start = E0+center[a]/g
        end = start+mp.sign(q[a])*t*c[a]/g
        windows[a] = (min(start,end),max(start,end))
    ordered = sorted(windows.values())
    min_clearance = min(b[0]-a[1] for a,b in zip(ordered,ordered[1:]))
    assert min_clearance > 0
    check_rule = quadrature(24)
    charge, energy = {}, {}
    entropy = mp.zero
    for a, (lo,hi) in windows.items():
        x, y = a
        charge[a] = energy[a] = mp.zero
        for node, weight in check_rule:
            E = lo+node*(hi-lo)
            xi, xj = beta[x]*(E-mu[x]), beta[y]*(E-mu[y])
            f = 1/(1+mp.exp(xi))-1/(1+mp.exp(xj))
            dn = (hi-lo)*weight*f
            assert q[a]*dn > 0 and (xj-xi)*dn > 0
            charge[a] += dn
            energy[a] += E*dn
            entropy += (xj-xi)*dn
    n, heat = node_sums(charge), node_sums(energy)
    J = n["H0"]
    Q = heat["H0"]
    P = V*J
    gap = 1-P/((1-cold/hot)*Q)
    ratio = P/(K*gap**2)
    assert J > 0 and Q > 0 and 0 < gap < 1
    normalized_balance = max(max(abs(n[u]/J),abs(heat[u]/Q)) for u in probes)
    independent_error = max(max(abs(charge[a]-I[a]*t**2/g)/J,
                                abs(energy[a]-(E0*I[a]+Z[a]/g)*t**2/g)/Q)
                            for a in q)
    entropy_error = abs(g*(Q-E0*J)/entropy-1)
    assert max(normalized_balance,independent_error) < mp.mpf("1e-59")
    assert entropy_error < mp.mpf("1e-41")
    assert abs(ratio/predicted-1) < mp.mpf("1e-5")
    assert 1 < ratio < (m+2)**2//4

    def fmt(x, digits=24):
        return mp.nstr(x,digits)

    return dict(
        probes=m, modes_per_terminal=1, e=fmt(e), t=fmt(t),
        TH=fmt(hot), TC=fmt(cold), v=fmt(v), V=fmt(V), K_star=fmt(K),
        particle_current=fmt(J), power=fmt(P), heat=fmt(Q), entropy=fmt(entropy),
        efficiency=fmt(P/Q,48), relative_Carnot_gap=fmt(gap),
        power_over_gap_squared=fmt(P/gap**2),
        power_over_K_star_gap_squared=fmt(ratio),
        fixed_e_leading_ratio=fmt(predicted), sharp_limit_ratio=(m+2)**2//4,
        Newton_iterations=step, divided_solve_residual=fmt(solve_error),
        maximum_probe_relative_residual=fmt(normalized_balance),
        maximum_edge_quadrature_discrepancy_relative_to_hot=fmt(independent_error),
        relative_entropy_identity_error=fmt(entropy_error),
        minimum_clearance_E=fmt(min_clearance),
        maximum_relative_width_change=fmt(max(abs(c[a]/c0[a]-1) for a in q)),
        states={u: dict(beta=fmt(beta[u],85),mu=fmt(mu[u],85)) for u in s},
        windows=[dict(pair=list(a), left_E=fmt(lo,85), right_E=fmt(hi,85),
                      width_E=fmt(hi-lo), signed_leading_current=fmt(q[a]))
                 for a,(lo,hi) in sorted(windows.items(),key=lambda item:item[1])],
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    mp.dps = 85
    settings = ((3,"0.001","1e-17"),(4,"1e-5","1e-16"))
    results = [trial(m,mp.mpf(e),mp.mpf(t)) for m,e,t in settings]
    print(json.dumps(dict(decimal_precision=mp.dps, solve_order=12, verify_order=24,
                          units="k_B = h_Planck = 1", trials=results),
                     sort_keys=True, indent=2))
