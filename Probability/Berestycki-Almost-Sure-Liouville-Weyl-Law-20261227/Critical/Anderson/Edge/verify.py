"""Exact finite identities used in the Edge manuscript. Requires SymPy."""
from sympy import (Matrix, Rational as rat, diag, eye, zeros, symbols, simplify,
                   limit, pi, sqrt, exp, log, integrate, oo)

t = symbols("t", positive=True)
# Two-dimensional blocks within each parity sector. A and Q do
# not commute. These are algebraic tests, not a PDE approximation.
rad = Matrix([[rat(6, 5), rat(8, 5)], [rat(8, 5), 4]])
odd = Matrix([[2, 1], [1, 2]])
A0 = diag(0, 80)
A1 = 2*odd**2 + diag(0, 5)
for d in (2, 3):
    n = 2*(1+d)
    I = eye(n)
    A = diag(A0, *([A1]*d))
    Q = diag(rad, *([odd]*d))
    assert Q*A != A*Q
    q = Q[:, 0]
    B, M = q.dot(q), 1
    modes = [2*Q[:, 2*j] for j in range(1, d+1)]
    V = modes[0].dot(modes[0])
    F = q*q.T/B + sum((u*u.T/V for u in modes), zeros(n))
    P = I-F
    R = diag(diag(0, rat(1, 80)), *([A1.inv()]*d))
    S = Q*R*Q
    T = P*S*P
    assert B == 4 and F**2 == F and P.rank() == d+1
    assert all(S*u == u/2 for u in modes)
    assert all((R*Q*u).dot(R*Q*u) == B/4 for u in modes)
    assert (I-2*T).is_positive_definite
    W = Q*(A+Q**2).inv()*Q
    m = (S-W).trace() - q.dot(S*q)/B - rat(d, 2)
    assert simplify(m - (T-W).trace()) == 0
    # Directly compute D+ / D- after removing exp(2 tr W)
    # via det(A-2Q^2+t I) / det(A+t I).
    numerator = (A-2*Q**2+t*I).det()
    denominator = (A+t*I).det()
    ratio = limit(t**(1-d)*numerator/denominator, t, 0)
    projected = -2*B/M*(B/(2*V))**d * (I-2*T).det()
    assert ratio == projected
    assert simplify(-2*m + 2*T.trace()-2*W.trace()) == 0
    print("d =", d, "finite determinant ratio after trace removal", ratio)
    b, v, mass, z = symbols("B V M Z", positive=True)
    c2 = (v/(2*pi))**d*z**2/(2*pi*b)
    dabs = 2*b/mass*(b/(2*v))**d*z**(-2)
    assert simplify(mass**2*(4*pi)**d*c2 - mass*b**d/(pi*dabs)) == 0
    alpha = 2-rat(d, 2)
    theta0 = rat(d, 2) + alpha*(d-1)/2
    assert theta0 == {2: rat(3, 2), 3: 2}[d]

# The two deterministic subtractions and endpoint conventions.
r, b = symbols("r b", positive=True)
for w in (0, 1):
    if w:
        raw = integrate((1-r)/(b+r), (r, 0, 1))
    else:
        # Reflection r -> 1-r halves the integral with numerator 1.
        s = sqrt(1+4*b)
        raw = log((s+1)/(s-1))/s
    assert limit(raw+log(b), b, 0, dir="+") == -w
    gamma, delta = symbols("gamma delta", positive=True)
    shift = t/2*(log(2*t/delta)-w)/(2*pi)-t*(log(2/delta)-gamma)/(4*pi)
    assert simplify(shift-t/(4*pi)*(log(t)+gamma-w)) == 0
    assert simplify(t**2/(2*t)-t/2) == 0
    print("planar w =", w, "finite part in 2 pi times triangle mean", -w)

a, j, u = symbols("a j u", positive=True)
assert integrate(4*pi*r**2*exp(-a*j*r/u), (r, 0, oo)) == 8*pi*(u/(a*j))**3
for n0 in range(1, 24):
    grid = [rat(i+1, n0+1) for i in range(n0)]
    cov = Matrix(n0, n0, lambda i, j: min(grid[i], grid[j])-grid[i]*grid[j])
    assert cov.det() == rat(1, n0+1)**(n0+1)
print("3D radial integral and 23 exact bridge covariance determinants passed")

# Window covariance, cubic completion, variance normalization.
y, v, w = symbols("y v w", real=True)
s, q = symbols("s q", positive=True)
assert simplify(2*s*q**2 - 8*q**3/3 - s**3/6
                + 8*(q-s/2)**2*(q+s/4)/3) == 0
assert simplify(((y-v)**2+(y-w)**2)/4
                - (y-(v+w)/2)**2/2 - (v-w)**2/8) == 0
sv, sw = t+v/sqrt(t), t+w/sqrt(t)
mid = (sv+sw)/2
assert simplify((2*mid**3 - sv**3 - sw**3)/12 + mid*(v-w)**2/(8*t)) == 0
assert simplify(pi**3/2*s/(s/2)*sqrt(s)/2/(pi**3*sqrt(pi*s/2))
                - 1/sqrt(2*pi)) == 0
print("Gaussian window, saddle point and variance normalization passed")

# The constrained optimization underlying the ballistic cost.
speed, travel = symbols("speed travel", positive=True)
cost = travel + speed**2/(4*travel)
assert simplify(cost-speed-(travel-speed/2)**2/travel) == 0
assert simplify(cost.subs(travel, 1)-1-speed**2/4) == 0
print("Travel cost minimization identity passed")

# Check explicit admissible multiscale parameters for any mu=1-1/n.
for n in range(2, 1025):
    mu = 1-rat(1, n)
    g = 1+rat(1, 2*n)
    nu = (1+mu)*(g-1)/2
    beta = (1+max(nu, mu*g))/2
    theta = min(1-beta, g-1-nu)/2
    assert mu*(g-1) < nu < g-1 and g*mu < beta < 1
    assert 0 < theta < g-1-nu and beta < 1-theta
print("Multiscale parameter checks through mu=1023/1024 passed")

# Hessian identity and gradient volume on a fully explicit pencil.
from itertools import combinations, product
from sympy import diff, trace
u, v, w = symbols("s u w", real=True)
A = diag(-1, 0, 0, 2)
e1 = Matrix([[1, 2, 0, 1], [2, 5, 1, 2],
             [0, 1, 1, 0], [1, 2, 0, 1]])
e2 = Matrix([1, 0, 2, -1])
e2 = e2 * e2.T
Auv = A + u*e1 + v*e2
def dd(x, y):
    return 4*(x*x+x*y+y*y) + 2
def gram_entry(e, f):
    return sum(dd(A[i,i], A[j,j])*e[i,j]*f[j,i]
               for i in range(A.rows) for j in range(A.rows))
F = trace(Auv**4 + Auv**2)
hessian = Matrix(2, 2, lambda i,j: diff(F, [u,v][i], [u,v][j]))
pred = Matrix(2, 2, lambda i,j: gram_entry([e1,e2][i], [e1,e2][j]))
assert hessian.subs({u:0,v:0}) == pred
assert pred.is_positive_definite
# Compare integrated Jacobian to the area from the boundary curve.
primitive = diff(F,u)
def boundary(variable, fixed, high, low, l, r):
    term=primitive*diff(F,v,variable)
    return integrate(term.subs(fixed, high)-term.subs(fixed,low),(variable,l,r))
area=integrate(hessian.det(),(u,-1,1),(v,-1,1))
assert area == boundary(v,u,1,-1,-1,1)-boundary(u,v,1,-1,-1,1)
print("Hessian on a double eigenvalue, integrated determinant", area)

# Disjoint families of Cauchy-Binet terms in the multiplicity count.
for k in (1,2,3):
    n=k+1
    rows=Matrix(k,n, lambda i,j: (i+1)**j)
    comps=[rows.row(i).T*rows.row(i) for i in range(k)]
    G=Matrix(k, k, lambda i,j: trace(comps[i]*comps[j]))
    cols=Matrix([list(M) for M in comps])
    total=0
    for a_idx in combinations(range(n),k):
        sub=0
        for b_idx in product(a_idx, repeat=k):
            sub+=cols[:,[a*n+b for a,b in zip(a_idx,b_idx)]].det()**2
        # Normalize an interpolating vector and use Cauchy-Schwarz.
        S=rows[:,a_idx]
        y=S.inv()*Matrix.ones(k,1)
        assert sub*y.dot(y)**k >= S.det()**2 > 0
        total+=sub
    assert 0 < total <= G.det()
    print("Restricted / full Gram determinant, k =",k, total,"/",G.det())
