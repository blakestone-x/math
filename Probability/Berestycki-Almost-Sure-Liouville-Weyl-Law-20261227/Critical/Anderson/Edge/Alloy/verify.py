"""Exact checks for the continuum factorial argument, with Python 3 and SymPy."""
from itertools import combinations
from math import factorial
from sympy import Matrix, eye, zeros, symbols, Rational as Q, expand, I, trace, simplify
from sympy import integrate, sqrt, cos, pi, log

t = symbols("t", real=True)
a, b, w, A, B, W = symbols("a b w A B W")
avg = expand(sum((a+2*t*u*b+t*t*u*u*w)*(A+2*t/u*B+t*t/u**2*W)
                 for u in [I**j for j in range(4)])/4)
assert expand(avg - a*A - 4*t*t*b*B - t**4*w*W) == 0
print("four-phase cancellation", avg)
z = Matrix([1,I])
assert (z.T*z)[0] == 0 and (z.H*z)[0] == 2
assert Matrix([[trace(eye(2)**2)]*2]*2).det() == 0
print("real-test false positive and complex witness checked")

# Exact Parseval frames from two rational orthonormal bases.
for n in range(1, 7):
    x = Matrix(range(1, n+1))
    H = eye(n) - 2*x*x.T/x.dot(x)
    assert H.T*H == eye(n)
    U = eye(n).col_join(H)
    M = [v.T*v/2 for v in (U.row(j) for j in range(2*n))]
    assert sum(M, zeros(n)) == eye(n)
    G = Matrix(2*n, 2*n, lambda i, j: trace(M[i]*M[j]))
    for k in range(1,n+1):
        minors = [G.extract(s,s).det() for s in combinations(range(2*n),k)]
        assert min(minors) >= 0
        falling = factorial(n)//factorial(n-k)
        assert factorial(k)*sum(minors) >= Q(falling,(2*n)**k)
        assert max(minors) >= Q(falling,(2*n)**(2*k))
    print("frame", n, "total at full order", factorial(n)*sum(minors))

# Divided-difference identity including off-diagonals at a repeated level.
K = Matrix.diag(-2, -2, 1, 4)
T = Matrix([[1, 3, 0, 2], [3, 0, -1, 0], [0, -1, 0, 1], [2, 0, 1, -3]])
f = t**4+3*t**2
fp, fpp = f.diff(t), f.diff(t,2)
def dd(x,y):
    return fpp.subs(t,x) if x == y else (fp.subs(t,x)-fp.subs(t,y))/(x-y)
d2 = sum(dd(K[i,i], K[j,j])*T[i,j]**2 for i in range(4) for j in range(4))
A = K+t*T
assert expand(trace(A**4+3*A**2)).coeff(t,2)*2 == d2
print("Hessian at multiplicity two", d2)

u = 1+I*sqrt(2)*cos(pi*t)
def cell(expr):
    return simplify(integrate(expand(expr), (t,0,1)))
assert cell(u*u) == 0
mass, energy = cell(u*u.conjugate()), cell(u.diff(t)*u.diff(t).conjugate())
assert mass == 2 and energy/mass == pi**2/2
print("cell threshold per unit kinetic coefficient", energy/mass)

assert log(2) < 1 and Q(5,4)**8*2 < 2**8
assert Q(3,4)*(Q(1,16)+Q(1,8)) > Q(1,8)
assert Q(1,6) > Q(1,8) > Q(3,4)*Q(1,16)
assert Q(15,16)-Q(1,4) > Q(4,9)
assert Q(4,3)-1-Q(1,16) > Q(1,16)
assert 2*Q(2,3) > 1 and 2*Q(1,3) < 1
assert Q(12,8) > 1
print("initial, induction, annulus and Poisson exponents checked")

# Rotation identity of the complex two-column argument.
a, b, c, d = symbols("a b c d")
rot = [eye(2), Matrix.diag(I,-I), Matrix([[0,1],[-1,0]]), Matrix([[0,I],[I,0]])]
C = Matrix([[a,b],[c,d]])
assert sum((U.H*C*U for U in rot), zeros(2)) == 2*trace(C)*eye(2)
for i, U in enumerate(rot):
    for j, V in enumerate(rot):
        assert U*V.H+V*U.H == 2*(i == j)*eye(2)
        assert U*V in rot or -U*V in rot
x, y, w, t = symbols("x y w t", real=True)
X = Matrix([[x+I*y,w+I*t]])
assert sum((X*U)[0,0].as_real_imag()[0]**2 for U in rot) == x*x+y*y+w*w+t*t
print("eight rotations, depolarization and Bessel row identity checked")
