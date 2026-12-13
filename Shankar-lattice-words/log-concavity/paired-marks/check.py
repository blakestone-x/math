"""Exact audits for 'Paired marks and descent log-concavity'. Python 3.10+, SymPy."""
from fractions import Fraction as F
from sympy import cancel, symbols


def algebra():
    # Work over Q(p,z,h,s1,...,s6); m=h^2. Substitute the linear constraints.
    p, z, h = symbols("p z h")
    s = symbols("s1:7")
    q, Y = 1-p, 1-z
    m = h*h
    k = m/(p*q)
    x, y = z*k, Y*k
    w = p*(x-y)/h
    sig = h*sum(s)
    E = w+s[2]-s[5]
    N = [x]*3+[y]*3
    e = [n*p+h*t for n, t in zip(N, s)]

    def rate(e):
        return e[0]*e[1]/x+e[3]*e[4]/y+k*e[2]*e[5]/(2*x*y)

    a = rate(e)/(3*k*p**2/2)
    c = rate([n-b for n, b in zip(N, e)])/(3*k*q**2/2)
    T = s[0]*s[1]/z+s[3]*s[4]/Y+s[2]*s[5]/(2*z*Y)
    U = w*(s[5]/Y-s[2]/z)/2
    assert cancel(3*m*(a-1)/2-q*(sig+q*U)-q*q*T) == 0
    assert cancel(3*m*(c-1)/2+p*(sig+q*U)-p*p*T) == 0
    assert cancel(3*m*(a-c)/2-sig-q*(U+T)+p*T) == 0
    assert cancel(U+T-s[0]*s[1]/z-s[3]*s[4]/Y
                  -(s[2]**2-E*s[2])/(2*z)-(s[5]**2+E*s[5])/(2*Y)) == 0
    print("Both rate expansions, their difference and (4) hold identically.")


def lower_exp(x):
    """Taylor lower bound, 201 terms for positive x."""
    assert x > 0
    v = F(1)
    for i in range(200, 0, -1):
        v = 1+v*F(x, i)
    return v


def constants():
    # R/sqrt(m) and R^2/sqrt(m) decrease as m increases.
    m = 360000
    h = 600
    H, R = 10, F('10.01')
    assert m == h*h and R-H >= F(1, h)
    z = F('.46')
    Z = z*(1-z)
    assert 4+1/(R*h) <= F('4.001')
    assert (4*R+F(1, h))/(2*h) < F('.04')
    assert R/(z*h) < F('.04') and z*m-3*R*h > 1
    assert (2+(F('1.5')+F('4.001')/2)*R**2/Z)*2/(3*m) < F('.004')
    neg = 1+(2+1/(R*h))**2/8
    pos = F('1.58')+1/(2*R*h)
    assert 2/R**2+max(neg, pos, F('1.5'))/Z < F('6.5')
    assert F('6.5')*R**2*2/(3*h) < F('.725')
    assert F('1.004')+F('1.28')/m <= F('1.005')
    assert F('1.28')*F('.996')/(F('1.004')*F('1.005')) > F('1.26')
    assert F('.725')**2/F('.996')**2 < F('.54')
    assert F('.71')-F('.355')**2/m > F(2, 3)/(1-F(1, 3*m))
    bound = 41*10**18
    assert F(2*m, bound) < F('.001')
    assert 3*m/F('.999') < 1082000 and 32*1082000**3 < bound
    print("Rate bounds and coverage hold at m=360000, k cutoff =", bound)

    # Reference box. Stirling uses pi < 22/7 and exp(1.01) < exp(2) < 9.
    assert F(1, 4*h) < F('.01') and F('.75')+F(1, h) < F('.76')
    assert F('.76')/(F('.49')*h) < F('.003')
    assert F('.76')**2 < 2*F('.49')*F('.997')**2
    assert 2*F(22, 7)*F('.51')*F('1.003')**2 < 4
    assert 3/(12*F('.49')*m*F('.997')) < F('.01')
    assert F('.4')*F('.2')**4/(4*20**6) > F('1e-12')
    # Balanced tail. Log derivative <= 19/H - 1.64 H, using m proportional to H^8.
    assert 1/(F('1.2')+F(2*H, 3*h)) > F('.82')
    assert F(H+2, H+1)**3/lower_exp(F('.82')*H) < F(1, 2)
    assert F(19, H)-F('1.64')*H < 0
    assert 7200*m*m*(H+1)**3/lower_exp(F('.82')*H**2) < F('1e-15')
    # Unbalanced and separated tails.
    assert (F('.2')*m-1)/4-1 >= F(m, 25)
    for a, b in [(25, 1300), (3, 30)]:
        assert F(1, a*a)/(2+F(2, 3*a)) >= F(1, b)
    assert m > 4*1300
    assert 28*m**4/lower_exp(F(m, 1300)) < F('1e-15')
    assert 2*F('1e-15') < F('.01')*F('1e-12')
    print("Reference-box, Bernstein and exponential inequalities pass.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    algebra()
    constants()
