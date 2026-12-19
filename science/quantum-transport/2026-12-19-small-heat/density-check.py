"""Free-line approximation diagnostic for quantization.md.

Numerical upper trials use one least-squares affine function per density
quantile. Arbitrary reassignment could only lower the integral. This gives
neither exact quadrature nor a lower certificate for finite counts.
"""
import numpy as np
from scipy.special import expit, roots_legendre
from scipy.interpolate import PchipInterpolator
from scipy.integrate import quad, cumulative_simpson


def g(x):
    return expit(x)*expit(-x)


def profile(x):
    return x*x*np.tanh(x/2)


def curvature(x):
    return 2*np.tanh(x/2)*(1-x*x*g(x))+8*x*g(x)


def density(x):
    return (g(x)*curvature(x)**2)**.2


def mesh():
    # x=u^5 smooths the fractional power in the density at the origin.
    u = np.linspace(.001, 110.**.2, 30001)
    x = u**5
    cdf = cumulative_simpson(5*u**4*density(x), x=u, initial=0)
    cdf /= cdf[-1]
    assert np.all(np.diff(cdf)>0)
    x[0] = 0.
    return PchipInterpolator(cdf,x)


def trial(n, inverse, degree):
    assert n%2 == 0
    edges = inverse(np.linspace(0.,1.,n//2+1))
    t,w = roots_legendre(degree)
    total = 0.
    for a,b in zip(edges[:-1],edges[1:]):
        z = (a+b)/2
        x = z + (b-a)*t/2
        weights = w*g(x)
        # Fit after subtracting a tangent to reduce cancellation.
        y = profile(x) - profile(z) - (x-z)*(2*z*np.tanh(z/2)+2*z*z*g(z))
        m = weights.sum()
        shift = (weights@t)/m
        slope = (weights@(y*(t-shift)))/(weights@((t-shift)**2))
        residual = y-(weights@y)/m-slope*(t-shift)
        total += (b-a)*(weights@(residual**2))  # double the positive half
    return n**4*total


if __name__ == '__main__':
    L = np.pi**2/3
    H,C = 2.,1.
    wH,wC = C/(16*L**4*H**7),1/(16*L**4*H**4*C**2)
    lam = 2*quad(density,0,np.inf,epsabs=1e-11,epsrel=1e-11)[0]
    K = lam**5/720
    share = wH**.2/(wH**.2+wC**.2)
    print(f'Lambda={lam:.11f}  Lambda^5/720={K:.10f}')
    print(f'H=2 C=1    hot fraction={share:.10f}')
    print(f'predicted N^4 gap / q^4 = {K*(wH**.2+wC**.2)**5:.10f}')
    print('   n    n^4 * assigned loss   ratio to limit   rule discrepancy')
    inverse = mesh()
    for i in range(1,13):
        n = 2**i
        loss = trial(n,inverse,96)
        check = trial(n,inverse,64)
        assert abs(loss/check-1) < 1e-6
        print(f'{n:5d}        {loss:13.6f}        {loss/K:10.8f}       {abs(loss/check-1):.2g}')
    assert abs(loss/K-1) < .01
