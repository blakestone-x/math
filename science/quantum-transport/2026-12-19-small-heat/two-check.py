"""Numerical diagnostics for two-crossover.md.  Requires NumPy and SciPy.

At fixed m=M*q, use both full affine lead-contact lines and one common
internal window at full transmission.  Solve at the limiting optimal bias.
These tests have no quadrature or rounding certificate.  The proof uses a
strict slack and interior controls for its rational approximation.
"""
import numpy as np
from scipy.optimize import brentq
from scipy.special import roots_legendre, expit

H, C = 2., 1.
D = H-C
eta = D/H
L = np.pi**2/3
A = (H+C)/(L*H**3)
U = (H+C)/H**3
B = 7*np.pi**4/45 - L
Xi = C*B/(16*L**4)*(H**-7 + H**-4*C**-3)
g0 = 1/C-1/H


def g(x):
    return expit(x)*expit(-x)


def b(v):
    return 4*C/3*np.sqrt(g0/(H**3*v**3*g(v)))


def bias(m):
    def deriv(v):
        return v**3*b(v)*(.5*np.tanh(v/2)-1.5/v)-2*U*np.sqrt(m)
    return brentq(deriv, 3., 100.)


def loss(m):
    v = bias(m)
    return A + U/v**2 + b(v)/np.sqrt(m)


def z(s):
    return brentq(lambda x: x*loss(s*x)-eta, 1e-15, 1.01*eta/A)


def rule(n):
    x, w = roots_legendre(n)
    return (x+1)/2, w/2


nodes, weights = rule(40)


def internal(q, M, v, a):
    V = D*v
    k = M//2-1
    assert k > 0
    p = eta*q - a*q*q
    assert p > 0
    I = p/V
    u = np.array([q/H**2, (p-q)/C**2])
    n = np.array([I/H, -I/C])
    tau = np.sqrt(1-(2*u+n*n)/L)
    dt = (2*u+n*n)/(L*(1+tau)*tau)  # reciprocal temperature ratio minus 1
    temp = np.array([H,C])*tau
    mu = np.array([-I,V+I])
    X = (mu[1]-mu[0])/(temp[0]-temp[1])
    Y = mu[0]+temp[0]*X
    gap = 1/temp[1]-1/temp[0]
    assert gap > 0
    R = a*q*q/C - np.dot([H,C], dt*u + n*n/tau)
    assert abs(R - gap*(q-Y*I)) < 1e-12*q
    scale = np.sqrt(2*I/(k*g(X)*gap))

    def moments(h):
        r = h*nodes
        u0 = np.exp(-X-r/temp[0])
        j = k*h*u0*(-np.expm1(-gap*r))/((1+u0)*(1+u0*np.exp(-gap*r)))
        return weights@j, weights@(j*r)

    t = brentq(lambda t: moments(t*scale)[0]/I-1, 0., 6., xtol=1e-14)
    particles, shifted = moments(t*scale)
    assert abs(particles/I-1) < 1e-12
    return (R-gap*shifted)/q**2, abs((particles*Y+shifted)/q-1)


def solve(q, m):
    v = bias(m)
    M = int(round(m/q))
    assert abs(M*q-m) < 1e-12
    target = loss(m)
    a = brentq(lambda a: internal(q, M, v, a)[0], .1*target, 2*target)
    err = internal(q, M, v, a)[1]
    assert err < 1e-12
    return a/target, err


# Positive half-line rule, doubled by symmetry.
x = (np.arange(0.,72.)[:,None]+nodes).ravel()
w = np.tile(2*weights,72)
gx, fx, hx = g(x), expit(-x), expit(x)
s, sw = rule(6)


def affine_loss(u):
    def profile(t):
        b0 = t*x
        ell = b0/2
        for _ in range(12):
            f = ell + hx*np.expm1(ell) - fx*np.expm1(-ell) - b0
            ell -= f/(1+hx*np.exp(ell)+fx*np.exp(-ell))
        j = gx*(-np.expm1(-ell))/(1+fx*np.expm1(-ell))
        return w@(j*x)-u, b0, ell

    t = brentq(lambda t: profile(t)[0], -.1, .1, xtol=1e-17)
    residual, b0, ell = profile(t)
    assert abs(residual) < 1e-14
    theta = np.sqrt(1-2*u/L)
    d = x*(2*u/(L*theta*(1+theta))) - ell
    # Integrate the negative second derivative from the exact maximizer.
    total = 0.
    for r, wt in zip(s,sw):
        y = ell + r*d
        curvature = g(x+y)*(2+(b0-y)*np.tanh((x+y)/2))
        total += wt*(1-r)*(w@(d*d*curvature))
    return total


if __name__ == '__main__':
    print('H=2  C=1')
    print(f'A={A:.10f} U={U:.10f} Xi={Xi:.12f} K={eta**2/A:.10f}')
    print(' m or s      v_m        a(m)     eta*z(s)      fraction of K')
    for m in [.02,.2,2.,20.,200.,2e4,2e8,2e20]:
        f = eta*z(m)
        print(f'{m:8.2g} {bias(m):10.6f} {loss(m):11.7f} {f:12.8f} {f*A/eta**2:15.9f}')
    print('Full-line affine trials at v_m and M=m/q, k=M//2-1')
    print('    m       q     (eta*q-p)/(a(m)*q^2)   relative energy balance error')
    for m in [.2,2.,20.]:
        for q in [1e-2,1e-3,1e-4,1e-5,1e-6]:
            ratio, err = solve(q,m)
            print(f'{m:5.1f}   {q:6.0e}         {ratio:13.9f}              {err:8.2g}')
        assert abs(ratio-1) < 1e-4
    print('Zero-charge affine projection at hot and cold leading heat moments')
    print('    q    combined excess / (Xi*q^4)')
    for q in [.04,.01,.002,.0005,.0001,.00002]:
        excess = C*(H*affine_loss(q/H**2) + C*affine_loss(-q/(H*C)))
        print(f'{q:8.1g}     {excess/(Xi*q**4):14.10f}')
    assert abs(excess/(Xi*q**4)-1) < 1e-4
