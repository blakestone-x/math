"""Check tapered-profile identities and finite losses by two quadrature orders."""
from math import exp, floor, log, log1p, expm1, pi, sqrt
import numpy as np

if not __debug__:
    raise RuntimeError("Enable assertions")


def design(L):
    h = L/2+log(L)
    m = floor(h*h/pi**2)
    roots = [exp(sqrt(h*h-pi*pi*j)-L/2) for j in range(1,m+1)]
    return 2+2*m,roots


def loss(L,order):
    n,roots = design(L)
    assert len(roots)*2+2 == n
    # y=1/x in the reciprocal outer integrals. Split near y=1.
    split = [0.,1.,*[1-exp(-k) for k in range(1,int(L/2)+3)]]
    split.extend(sqrt((1-r)/(1+r)) for r in roots if r<1)
    edges = np.unique(split)
    half = np.diff(edges)/2
    nodes,weights = np.polynomial.legendre.leggauss(order)
    y = (edges[:-1,None]+half[:,None]*(1+nodes)).ravel()
    wt = (half[:,None]*weights).ravel()
    u = (1-y)*(1+y)/(1+y*y)
    H = np.ones_like(y)
    for r in roots:
        H *= ((r-u)/(r+u))**2
    assert np.max(H)<=1
    G = H/(1+y**4*H)
    # m0=2*(1+E0), m2=(2/3)*(1+E2). Use log1p for tiny losses.
    E0 = wt @ ((1-y*y)*y*y*G)
    E2 = 3*(wt @ ((1-y**6)*G))
    return -expm1(1.5*log1p(E0)-.5*log1p(E2))


for exponent in (1,2,3,4,6,12):
    epsilon = 10.**(-exponent)
    L = 4
    while 1500*L**3*exp(-L)>epsilon:
        L += 1
    n,_ = design(L)
    x,y = loss(L,32),loss(L,64)
    assert 0 < y <= 1500*L**3*exp(-L) <= epsilon
    assert abs(x/y-1)<1e-5
    print(f"loss target {epsilon:.0e}, L={L}, n={n}, switch poles {2*n}, "
          f"six-filter poles {3*n+6}, numerical loss {y:.7g}")
print("PASS")
