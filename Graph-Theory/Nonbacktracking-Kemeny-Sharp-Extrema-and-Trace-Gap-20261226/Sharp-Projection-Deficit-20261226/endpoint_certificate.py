"""Verify the edge charges in the 3/40 tree-variance estimate.

Requires SymPy. All operations are over Z[U,V,W]. Run with Python 3.
The check is a finite coefficient computation for all real d,e,m in
the stated ranges, not a test over a finite collection of graphs.
"""
from sympy import Poly, symbols

VARIABLES = symbols("U V W")
u, v, t = (Poly(x, *VARIABLES, domain="ZZ") for x in VARIABLES)


def verify(label, polynomial):
    if any(coef < 0 for coef in polynomial.coeffs()):
        raise AssertionError(f"Negative coefficient for {label}")
    print(f"{label}: degree {polynomial.total_degree()}, "
          f"{len(polynomial.terms())} positive coefficients")


def endpoint(d, e, m, s):
    """Numerator and positive denominator of C_d(y).

    s=2 or 3 means the other d-m incident resistances all equal
    w_d+1/6 or w_d+1/2 respectively, besides m copies of r=w_d+w_e.
    """
    r = 3*(d*e-d-e)                    # 3de times r
    a = (s*d-3)*e                     # 3de times w_d+1/6 or w_d+1/2
    b = m*a + (d-m)*r                 # y=a/b
    return (23*d+20)*b + 20*d*(d-3)*a, 40*d**2*b


def ordinary(s, j):
    d = 3+u
    e = d+v
    r = 3*(d*e-d-e)
    a = (s*d-3)*e*(e-1) + (j*e-3)*d*(d-1)
    b = a + (d-1)*(e-1)*r             # P=a/b
    x, X = endpoint(d, e, 1, s)
    y, Y = endpoint(e, d, 1, j)
    # 2 b^2 X Y times P(3/2-P) - C_d - C_e.
    verify(f"single ({s},{j})", a*(3*b-2*a)*X*Y - 2*b**2*(x*Y+y*X))


def parallel(label, m, d_min, num, den):
    d = d_min+u
    e = d+v
    r = 3*(d*e-d-e)
    a = (2*d-3)*e*(e-m) + (2*e-3)*d*(d-m)
    b = m*a + (d-m)*(e-m)*r           # P=a/b, continuous at d=e=m
    x, X = endpoint(d, e, m, 3)
    y, Y = endpoint(e, d, m, 3)
    # 2 b^2 r^2 times mP(3/2-P)+(m-1) (2w_d w_e / (w_d+w_e)^2)(1-P)^2.
    benefit = m*a*(3*b-2*a)*r**2 + (m-1)*9*d*e*(d-2)*(e-2)*(b-a)**2
    # Clear denominators in the inequality with margin num/den per bundle.
    verify(label, den*benefit*X*Y
           - 2*b**2*r**2*(den*m*(x*Y+y*X)+num*X*Y))


if __name__ == "__main__":
    for i in (2, 3):
        for j in (2, 3):
            ordinary(i, j)
    parallel("double", 2, 3, 16, 225)
    parallel("triple", 3, 3, 23, 180)
    parallel("four or more", 4+t, 4+t, 71*(3+t), 480)
