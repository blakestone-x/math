"""Finite and symbolic checks only. Run with python3 -B verify.py (SymPy)."""
from itertools import product
from fractions import Fraction as F
import sympy as S


def kernel_identities():
    # Regard the curve values and primitive values as independent real symbols.
    s, t, x, y = S.symbols("s1 s2 t1 t2", real=True)
    p, q, r, u, a, b, c, e = S.symbols("p q r u a b c e", real=True)
    g, k, l, m = p+S.I*q, r+S.I*u, a+S.I*b, c+S.I*e
    al, be = S.symbols("A_s A_t", real=True)
    d = 1/(3*s)
    abs2 = lambda z: S.expand(z*z.conjugate())
    D = (x-s)**2 + (y-t)**2 - abs2(l-g) - abs2(m-k)
    W = be-al-S.im(g.conjugate()*l+k.conjugate()*m).expand(complex=True)
    P = (1+S.I*d*(y-t)-d**2*(D+(y-t)**2)/2
         + S.I*d**2*(2*(x-s)*(y-t)+W))
    def B(X, Y, G, K, A):
        return (-(X**2+2*Y**2-abs2(G)-abs2(K))/2+S.I*(2*X*Y+A)
                +(s-2*S.I*t)*(X+S.I*Y)-g.conjugate()*G-k.conjugate()*K)
    assert S.cancel(P-1-d**2*(B(x,y,l,m,be)-B(s,t,g,k,al))) == 0
    h, R, V = S.symbols("h R V", real=True)
    expr = 1+S.I*d*h*y-d**2*h**2*(R+y**2)/2+S.I*d**2*h**2*V
    assert S.expand(abs2(expr)).coeff(h, 2) == -d**2*R
    assert S.diff(d,s) == -1/(3*s**2)
    print("Five-coordinate factorization, second-order deficit and curl verified symbolically")


def ray_lifts():
    count = 0
    for L in range(1, 9):
        for den in range(2, 23):
            t = F(1, den)
            z = t
            for j in range(L-1):
                assert (1-z*z)**2+z*z <= 1
                z = z*z
            assert 1+z*z == 1+t**(2**L)
            count += 1
    print(count, "exact polydisk lifts through order 256")


def cantortest():
    # Illustration for mu(t)=t^3, in a rational chart. At an individual
    # split use an independent power deficit and a rational unit phase.
    count = 0
    for j in range(1, 17):
        t = F(1, 2**(8*j+12))
        u = t*F(1, 2**j)
        rho = 1-t**3
        re = rho*(1-u*u)/(1+u*u)
        im = rho*(2*u)/(1+u*u)
        assert re**2+im**2 == rho**2
        R = (1-re**2+im**2)**2 + 4*(re*im)**2
        assert R > (j+1)*2*(1-rho)
        assert (1-re)**2+im**2 < 5*u**2
        count += 1
    print(count, "rational tests of strict separation at individual binary splits")


def finite_residual():
    for t in (F(j,10000) for j in range(813)):
        assert (1-15*t/16)**2+t/16 <= 1-3*t/2
        assert 1-3*t/2 <= (1-3*t/4)**2
    print("Residual slack checked at 813 rational parameters")
    # The smooth two-dimensional example uses h with rational cos and sin.
    for p, q in product(range(1, 20), repeat=2):
        t = F(p, q)
        co, si = (1-t*t)/(1+t*t), 2*t/(1+t*t)
        variance = 1-co*co-si*si/4
        assert variance == 3*si*si/4
        assert (F(9,10)*si)**2 > F(1,10)*4*variance
    print("361 exact variance contradictions for a common support of mass at least 9/10")


if __name__ == "__main__":
    kernel_identities()
    ray_lifts()
    cantortest()
    finite_residual()


def matrix_faces():
    s, p, q, d, t = S.symbols("s p q d t", real=True)
    A = S.Matrix([[1, t*p], [t*q, s+t*d]])
    H = (p*p+q*q+2*s*p*q)/(1-s*s)
    det = S.expand((A*A.T-S.eye(2)*(1+t*t*H)).det())
    for j in range(3):
        assert S.cancel(det.coeff(t, j)) == 0
    assert S.cancel(H - ((p+q)**2/(2*(1-s))+(p-q)**2/(2*(1+s)))) == 0
    print("Spectral Hessian verified by second-order characteristic polynomial and diagonalization")
    for k, m in product(range(31), range(1, 32)):
        r = 1-F(1, 3*(k+m))
        delta = 1-r*r
        assert 1-(k+1)*delta > (m-1)*delta
    print("961 exact final-derivative mass budgets checked")


if __name__ == "__main__":
    matrix_faces()


def limit_point_checks():
    count = 0
    for n in range(1, 33):
        coef = [F(0)]*65
        coef[n] = 1-F(1, 2**n)
        for j in range(n, 65):
            if j > n:
                coef[j-1] -= F(2**j-2, 2**j)
                coef[j] += F(2**j-1, 2**j)
            assert not any(coef[:j]) and coef[j] == 1-F(1, 2**j)
            eps, step = F(1, 16000*4**j), F(1, 16*2**j)
            assert step-eps > step/2+eps/4
            assert 2**(j-1)*(step-eps) >= F(49, 1600)
            assert 2**j*(step+eps) < F(1, 8)
            count += 1
    print(count, "shifted phase telescopes and clipping thresholds verified")
    x, y, p, q, v = S.symbols("x y p q v")
    H = p*x+(1-p)*y
    f = lambda z: (1-q)*z+q*(H+(v-H)/q)
    assert S.cancel(p*f(x)+(1-p)*f(y)-v) == 0
    for j in range(10, 501):
        m = j//10
        Q = F(1, 2**(3*j+12*(m-1)))
        assert F(1, 2**(8*j))/Q == F(1, 2**(5*j-12*(m-1)))
        assert 5*j-12*(m-1) >= F(19, 5)*j+12
    print("Two-limit splitting identity and 491 varying-depth estimates verified")


if __name__ == "__main__":
    limit_point_checks()
