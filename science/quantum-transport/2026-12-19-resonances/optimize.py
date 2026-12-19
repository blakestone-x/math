"""Optional floating-point design search. certify.py uses fixed rational inputs."""
from math import sqrt

import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize
from scipy.special import roots_legendre


nodes, weights = roots_legendre(512)
y = (1+nodes)/(1-nodes)
weights = 4*weights/(1-nodes)**2


def coefficient(params, n, adaptive=False):
    def W(x):
        A = x**n + sum(a*x**(n-2-2*i) for i,a in enumerate(params[:n//2]))
        B = 1 + sum(b*x**(2+2*i) for i,b in enumerate(params[n//2:]))
        return B*B/(B*B+A*A)

    if adaptive:
        M0 = 2*quad(W,0,1,epsabs=1e-11)[0]+2*quad(W,1,np.inf,epsabs=1e-11)[0]
        M2 = 2*quad(lambda x: x*x*W(x),0,1,epsabs=1e-11)[0]
        M2 += 2*quad(lambda x: x*x*W(x),1,np.inf,epsabs=1e-11)[0]
    else:
        values = W(y)
        M0 = weights@values
        M2 = weights@(y*y*values)
    return 3*M0**1.5/sqrt(12*M2)


if __name__ == '__main__':
    for n in range(3,9):
        start = [-.5]+[0.]*(2*(n//2)-2)
        r = minimize(lambda x:-coefficient(x,n),start,method='BFGS',tol=1e-11)
        q = minimize(lambda x:-coefficient(x,n,True),r.x,method='BFGS',tol=1e-10)
        print(n,q.x,-q.fun,flush=True)
