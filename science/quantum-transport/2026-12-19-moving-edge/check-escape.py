"""Evaluate the moving-edge support and tail sandwich with mpmath 1.3.0.
Numerical consistency check only. No certified finite-degree constants.
"""
from mpmath import mp


def example(n):
    # At c=s/n the upper endpoint is (n-1)v, v -> 1.14455...
    mp.dps = n+50
    s = r = mp.mpf(1)/2
    c = s/n
    alpha, beta = s/c, s*(1-c)/(r*c)

    def L(v):
        return mp.log1p(mp.exp(-v))

    def f(v):
        return 1/(1+mp.exp(v))

    def D(v):
        return -mp.polylog(2, -mp.exp(-v))

    def Q(v):
        return s*v*L(v) + (1-r*r)*D(v)

    def P(v):
        return s*s*v*L(v)

    def deriv(v):
        gv = s*((s+c*r)*L(v)-(s-c)*v*f(v))
        return gv + c*(-alpha*L(alpha*v)+r*r*beta*L(beta*v))

    v = mp.findroot(deriv, (1, 2))
    B = (alpha-1)*v
    J = c*(D(alpha*v)-r*r*D(beta*v))
    Jc = J/c + alpha*v*(L(alpha*v)-r*L(beta*v))
    q = Q(v)-Jc
    v0 = mp.findroot(lambda z: Q(z)-q, (1, 2))
    excess = P(v)-c*Jc+J-P(v0)
    assert 0 < excess < P(v)
    eps = excess
    power_log = -mp.log(eps)
    first_order = c*mp.exp(-v-B)
    assert abs(excess/J-1) < 1/B**2
    assert abs(excess/first_order-1) < 1/B**2
    # At the step threshold, L-B-log B tends to v*-log(s v*).
    v_star = mp.findroot(lambda z: L(z)-z*f(z), (1, 2))
    limit = v_star-mp.log(s*v_star)
    residual = power_log-B-mp.log(B)
    assert abs(residual-limit) < 10/B
    return B, q, excess, excess/J-1, residual, limit


if __name__ == "__main__":
    print("r=1/2, c=(1-r)/n, eps=Delta, L=-log(eps)")
    print("n  B  q  Delta  Delta/J-1  L-B-log(B)  limiting_residual")
    for n in [10, 20, 40, 80, 160]:
        print(n, *(mp.nstr(x, 10) for x in example(n)))
