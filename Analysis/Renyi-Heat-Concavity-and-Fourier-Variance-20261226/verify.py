"""Exact supporting checks for paper.tex. Uses Python 3 and SymPy.

Only one illustrative display uses floating point. The inequalities and
identities in the assertions are exact. The analytic arguments are separate.
"""
import sympy as s

def zero(expr):
    assert s.factor(expr) == 0, s.factor(expr)

def forms():
    n, j, V, q, U, m = s.symbols("n J V Q U m", positive=True)
    D = V + q**2
    M = U + q**2  # E A²
    K = D - j
    c = (M-K)/2  # E H[v,v]
    t = M+K      # E A tr H
    trace2 = D + 2*t-M
    # n E || H° - m (vv^T)° ||²
    W = n*j - trace2 - 2*m*(n*c-t) + (n-1)*m**2*M
    zero(j-(4*n-1)*D/(n*(n+2))
         -(n-1)*W.subs(m,-1/(n-1))/(n*(n+2)))
    zero(4*D-j - (2*(D+2*K/3+M/9) + j-4*c/3+4*M/9))
    r = s.symbols("r", positive=True)
    zero(W.subs({n:r**2,m:2/(r+1)})-(r-1)/(r+1)
         *((r**2+2)*j+(2*r-1)*(V-U)))
    alpha = 2*(n-1)**2/(2*n**2+1)
    zero(2/alpha-1 - n*(n+2)/(n-1)**2)
    ratio = (2*r-1)/(r**2+4*r)
    zero(2+2*ratio/(1-2*ratio) - 2*(r+1)**2/(r**2+2))
    print("Trace-free identities and order endpoints passed")

def scalar():
    j, M, q, m, b, z = s.symbols("J M Q m b z")
    residual = j-4*m*M/3+m**2*M-(2-m)**2*q**2
    B = (2-m)**2+b-1
    C = (4*m-3*m**2+b-1)/3
    zero(j+(b-1)*(q**2+M/3)-residual-B*q**2-C*M)
    arg = {m:(2-z)/3, b:(z**2-1)/3}
    zero(C.subs(arg))
    zero((B-(8+12*b+8*z)/9).subs(arg))
    print("Scalar identity and optimized exponent passed")

def radial():
    n, p, a, t = s.symbols("n p a t")
    # Gamma recurrence for R² as a multiple of E r^(2p-4).
    m3 = (n+2*p-4)/2
    m4 = m3*(n+3*p-4)/2
    zero(m4-2*(n+p-2)*m3+(n+p-2)**2 -
         (n**2 + n*p + 2*p**2 - 4*p)/4)
    # Bernoulli-polynomial coefficients of log Gamma ratio in 1/z.
    B = lambda k: s.bernoulli(k,2*a)-2*s.bernoulli(k,a)+s.bernoulli(k,0)
    l1, l2 = B(2)/2, -B(3)/6
    zero(l1-a**2)
    zero(l2+l1**2/2-a**2*(a-1)**2/2)
    # t=1/p, 1/z=t² when n=p³.
    G = 1+l1*t**2+(l2+l1**2/2)*t**4
    G = G.subs(a,1-2*t)/(1+(1-2*t)*t**2)**2
    v = (1+t**2+(2-4*t)*t**4)*G-1
    zero(s.series(v,t,0,5).removeO()-6*t**4)
    print("Radial recurrence and Stirling coefficients passed")

def examples():
    # p=8, n=94. Γ(1/4)Γ(3/4)/Γ(1/2)^2 = sqrt(2).
    n, p = 94, 8
    coef = s.rf(s.Rational(1,4),13)*s.rf(s.Rational(3,4),11)
    coef /= s.rf(s.Rational(1,2),12)**2
    M = 4*coef/(n+p-2)**2  # M/Q² divided by sqrt(2)
    a = s.Rational(n,2) * (n**2+n*p+2*p**2-4*p-(n+p**2-2*p))*M
    b = 2*n
    assert 0 < a and 2*a*a < b*b
    print("Order 3, n=94, p=8, strict failure verified by squaring")
    print("Curvature ratio, approximate display only", s.N(a*s.sqrt(2)-b, 10))
    # p=1/2, alpha=1/2 gives a=-3, so ratios are rational.
    n, p = 20, s.Rational(1,2)
    z = n/p
    M = 4*s.gamma(z-6)*s.gamma(z)/((n+p-2)**2*s.gamma(z-3)**2)
    V = (n*n+n*p+2*p*p-4*p)*M/4-1
    J = (n+p*p-2*p)*M
    ratio = s.Rational(n,4)*(3*J-2*V)
    assert ratio < 0
    print("Order 1/2, n=20, p=1/2, unsmoothed curvature ratio", ratio)

def constants():
    pi_upper = s.Rational(22,7)
    assert (pi_upper+s.Rational(1,2))**2*17 < 16**2
    assert s.Rational(9,5)**2 > pi_upper
    assert s.Rational(49,20)**2 > 6
    assert 4*s.Rational(9,5)+4*s.Rational(49,20)+1 == 18
    assert 16*17 < 17**2
    assert 19**2 > 18*19+17
    assert 4*40000 == 20**4
    print("Nonlinear estimate constants passed")

if __name__ == "__main__":
    forms()
    scalar()
    radial()
    examples()
    constants()
