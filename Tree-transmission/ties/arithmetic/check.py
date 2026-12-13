"""Identity checks, direct arm-distance comparison, and the small census.
Requires Python 3.10+ with SymPy. Keep assertions enabled.
"""
from math import isqrt
import sympy as S


def symbolic():
    # Derive (1) and (2) from the two leaf-insertion losses.
    n, k, p, u, P, U, c, h, L, T = S.symbols("n k p u P U c h L T")
    r, s = S.sqrt(2), S.sqrt(3)
    alpha = (-5 - 12*s + 16*r)/3
    beta = (114 - 4*r - 12*s - 48*r*s)/9
    h0 = S.expand(3*beta + 6*alpha/s - 8*alpha/r)
    assert -S.Rational(770, 100) < h0 < -S.Rational(769, 100)
    for d, low, high in ((0, -18, 2), (1, -19, 3)):
        radius = 8 + 6*(1-abs(d-1/s))
        assert low-1 < h0-radius < low and high < h0+radius < high+1
    print("Limiting intervals for h give at most 88 triples (e,d,h).")
    for e in (0, 1):
        m, i = (n-e)/2, k-S.Rational(e, 2)
        y = n - 2 + i*(i-1+e)
        shift = (i*(m-1)*(1+e) - 2*(i**3-i)/3
                 - (1+2*e-n)*i*(i-1)/2)
        z = n-1+S.Rational(1-e, 4)
        ym, yp = (n-2+(k+S.Rational(t, 2))**2 for t in (-1, 1))

        def phi(v, w):
            return 2*w*v - 2*w**3/3 + w/6

        for d in (0, 1):
            corr = phi(ym, u-S.Rational(d, 2)) + phi(yp, u+S.Rational(d, 2))
            gb = (2*n-3)*(n-2)+e - 4*(phi(z, p)-2*n+2+e)
            gt = (n-1)*y + 2*shift - corr + 2*(n-2+2*k*k)
            D = (n*n+(k-2*k*k+2)*n + 4*(k**3-k)/3 - 2*k*k - 3*e
                 + corr-4*phi(z, p))
            assert S.expand(gb-gt-D) == 0
            Q = (24*r*P**2-24*alpha*P-12*s*U**2+12*alpha*U
                 +(8*r-12*s-7)*c+(6-3*s)*d+6*r*e-44*s-14+48*r)
            R = (8*P**3+(16+6*e-24*c)*P-4*U**3
                 +(12*c-20-3*d)*U+3*c**2+6*c-9*e)
            expr = D.subs({n: 2*k*k+alpha*k+c, p: r*k+P, u: s*k+U})
            assert S.expand(3*expr-6*k*k*(c-beta)-k*Q-R) == 0

            # X = (2k,2p,2u,1) with the constant coordinate homogenized to T.
            x = S.symbols("x0:3") + (T,)
            kk = x[0]/2
            PP, UU = x[1]/2-r*kk, x[2]/2-s*kk
            LL = (16*PP - 12*UU + (h-3*beta)*T)/3
            assert S.expand(UU-4*PP/3-(h-3*beta)*T/12+LL/4) == 0
            forms = (kk, PP, LL, T)
            A = S.Matrix([[f.coeff(v) for v in x]
                          for f in map(S.expand, forms)])
            assert A.det() == -S.Rational(1, 2)

            def products(y):
                return [a*b for j, a in enumerate(y) for b in y[j:]]

            # Homogenize all terms in Q to degree two.
            q = S.cancel(T*T*Q.subs({P: PP/T, U: UU/T, c: beta+LL/T}))
            polys = products(forms)
            polys[2] += q/6
            M = S.Matrix([[f.coeff_monomial(v) for v in products(x)]
                          for f in (S.Poly(z, *x) for z in polys)])
            assert M.det(method="domain-ge") == -S.Rational(1, 32)
            print(f"e={e} d={d} identities (1),(2),(3) valid,"
                  " determinants -1/2 and -1/32")


def score(arms):
    # On an arm of length a, positive depths j=1..a have component
    # sizes a-j+1. Subtract the common transmission at the branch.
    n = sum(arms)+1
    values = [0]
    for a in arms:
        values.extend(j*(n-2*a+j-1) for j in range(1, a+1))
    values.sort()
    return sum((2*j+1-n)*v for j, v in enumerate(values))


def check_difference(n, x):
    e = n % 2

    def phi(t):
        w = e+2*((isqrt(t)+1-e)//2)
        return w*(3*t-w*w+1)

    return (12*n*n+(6*x-6*x*x+24)*n+2*x**3-6*x*x-8*x-36*e
            + phi(4*n-8+(x+1)**2)+phi(4*n-8+(x-1)**2)-4*phi(4*n-3-e))


def direct():
    diffs = 0
    ties = []
    for n in range(5, 1024):
        m, e = divmod(n, 2)
        b = score((1, 1, (n-3)//2, (n-2)//2))
        for i in range(m-1):
            t = score((1, m-1-i, m-1+e+i))
            assert 12*(t-b) == check_difference(n, 2*i+e)
            diffs += 1
            if t == b:
                ties.append((n, i, b))
    print(f"Direct arm scores checked at {diffs} placements, 5 <= n < 1024.")
    print(f"Ties (n,i,score) = {ties}")
    assert ties == [(27, 4, 21246), (86, 7, 2267292)]


def strip():
    """Independent direct scan, no continued fractions, through i < 2^20."""
    W = 10**60
    r, s, t = (isqrt(c*W*W) for c in (2, 3, 6))
    alpha = (16*r-12*s-5*W)//3
    twobeta = (228*W-8*r-24*s-96*t)//9
    for e in (0, 1):
        keep = plus = zeros = 0
        for i in range(16, 2**20):
            x = 2*i+e
            j, rem = divmod(alpha*x+twobeta-e*W, 4*W)
            # rem / W approximates 4(theta i + gamma_e - j).
            assert min(rem, 4*W-rem) > 20*(x+1)
            assert abs(i*rem-40*W) > 20*i*(x+1)
            if i*rem > 40*W:
                continue
            n = (x*x+4*j+e)//2
            if n < 1024:
                continue
            value = check_difference(n, x)
            keep += 1
            plus += value > 0
            zeros += value == 0
        print(f"Direct strip, i < 2^20, e={e}, retained={keep}, positive={plus}, ties={zeros}")
        assert (keep, plus, zeros) == ((104, 27, 0), (106, 37, 0))[e]


if __name__ == "__main__":
    assert __debug__
    symbolic()
    strip()
    direct()
