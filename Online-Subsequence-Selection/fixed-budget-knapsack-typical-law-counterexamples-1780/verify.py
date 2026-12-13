"""Integer/rational diagnostics for the thin-transition example. Python 3."""
from fractions import Fraction as F
if not __debug__:
    raise SystemExit("enable assertions")

# Root diagnostics use no floating-point special functions.
# For 0<a<1 integrate w^(-a) P(w+t) exp(-(w+t)^2/2) on [0,infty).
# Divide by H^(1-a); this factor >=1 does not affect signs. The two
# derivative tests use P(X)=1-X^2 or -X respectively.
def derivative(a, t, high):
    assert 0 < a < 1 and abs(t) <= 1
    H, N = 10, 190
    # Moment recurrence by integrating (w^(1-a) (w+t)^j)'.
    M = [1/(1-a)]
    power = F(1)
    for j in range(1, 2*N+5):
        power *= H+t
        M.append((power+j*t*M[-1])/(j+1-a))
    # Maclaurin polynomial for exp(-u), u >= 0. Remainder is bounded
    # by u^(N+1)/(N+1)! everywhere, regardless of early term sizes.
    c, val = F(1), F(0)
    for i in range(N+1):
        val += c*(M[2*i]-M[2*i+2] if high else -M[2*i+1])
        c /= -2*(i+1)
    trunc = abs(c)*(M[2*N+2]+M[2*N+4])  # both |P(X)| <= 1+X^2
    # Outside H: w^(-a)<=1 and X>=9. The Gaussian integral of
    # (1+X^2) from 9 to infinity <= (9+2/9)e^(-81/2).
    tail = 10*F(2, 5)**40
    assert 0 < trunc < tail
    assert abs(val) > trunc + tail
    return 1 if val > 0 else -1


def peaks():
    # Candidate decimal centers only. At the lower endpoint both
    # peaks must lie to the left of their respective test points,
    # hence b(v)+b(v/r) < 0. Reverse signs at the upper endpoint.
    pts = [(1, "1.381931626718", ".432203685197"),
           (2, "1.215076267849", ".253651791591"),
           (8, "1.059949996181", ".073798853651"),
           (32, "1.015458370629", ".019283086233"),
           (128, "1.003895714537", ".004876730225")]
    for j, x, y in pts:
        r = 1+F(1, j)
        t = F(y)
        for sign in (-1, 1):
            v = F(x)+sign*F(1, 10**10)
            assert 1 < v < r
            assert derivative(v-1, t, True) == sign
            assert derivative(v/r, -t, False) == sign
        print("r=%s: |nu-%s| < 10^-10" % (r, x))


def constants():
    A = F(3, 2)/(2**3-1)
    Q = F(7, 3)/(2**4-1)
    c1, c2, s2 = A, 2*A, Q/A
    assert A == F(3,14) and Q == F(7,45) and s2 == F(98,135)
    assert s2*(c1+c2)/4 == F(7,60)
    assert s2*c1/2 == F(7,90)
    assert (c1-c2)**2*s2/(12*F(22,7)*c2) > F(1,504)
    # In b(1+e)/sqrt(pi/2) = e+(log2-1)e^2+..., check matching
    # with nu=1+delta/2-(log2)delta^2/4. Treat log2 as formal;
    # the coefficient of delta^2 is linear, so two points suffice.
    for x in (F(0), F(1)):
        p, q = F(1,2), -x/4
        assert p+(p-1) == 0
        assert q+(q-p+1)+(x-1)*(p*p+(p-1)**2) == 0
    print("dyadic moments, exact separation, small-jump matching: PASS")


def anchors():
    # Exact forecasts on ideal plateau densities. Litmus test for
    # sign, dual scaling and the distinction between the heuristic
    # and minimization of the linearized expression (16).
    count = 0
    for rootL in (16, 32, 64, 128, 256):
        L = rootL*rootL
        for j in (1, 2, 4, 16):
            cp = F(3,14)
            cm = cp*(1+F(1,j))
            for i in range(-24, 25):
                r = F(i, 8)
                c = cm if r < 0 else cp
                t = 1/(1-r/rootL)
                v = t-1
                # The density on this side is a/c.
                mean_ratio = 1+(t*t-1)/(2*c)
                loss = L*v*v/(2*c)
                z = (mean_ratio-1)*rootL
                assert loss + r*rootL*(1-mean_ratio) == -r*r*t/(2*c)
                assert loss == c*z*z/2 * (2/(t+1))**2
                # Probe both sides of the optimizer and both plateaus.
                for q in (F(-1,4), F(-1,32), F(0), F(1,32), F(1,4),
                          v-F(1,16), v+F(1,16)):
                    p = cm if q < 0 else cp
                    alt = L*q*q/(2*p)-r*rootL*(2*q+q*q)/(2*p)
                    assert alt >= -r*r*t/(2*c)
                    count += 1
    print("one-step plateaus / signed competitors:", count)

if __name__ == "__main__":
    constants()
    anchors()
    peaks()
    print("PASS")

