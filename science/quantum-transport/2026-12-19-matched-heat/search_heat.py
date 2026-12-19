"""Optional floating-point discovery procedure. Requires SciPy and NumPy.

The certificate uses designs.json directly, independently of solver convergence.
"""

from math import exp, log1p

import numpy as np
from scipy.optimize import minimize
from scipy.special import spence

P0, Q0 = 0.316346711, 1.520925065
SETTINGS = {"ftol": 1e-12, "maxiter": 400}
START = [1.51629854, 1.19715635, .87121632, 1.65875584, .52781342,
         .18073696, 1.34419225, 5.13194846]


def primitive(state, x):
    a, b = state
    w = exp(-a-b*x)
    j = -log1p(w)
    return np.array([j/b, (x*j+spence(1+w)/b)/b])


def edge(i, j, l, r):
    return primitive(i,r)-primitive(i,l)-primitive(j,r)+primitive(j,l)


def solve(mode):
    def evaluate(q):
        v,a,b,d,e,z,l,r,R = q[:9]
        H,A,B,C = (v,.5),(a,b),(d,e),(v,1)
        if mode == "bounded":
            ac,hb,ka,kb = q[9:]
            HA = edge(H,B,hb,z)+kb*edge(H,B,-32,hb)
            CA = edge(A,C,ac,z)+ka*edge(A,C,-32,ac)
        else:
            HA,CA = edge(H,B,-32,z),edge(A,C,-32,z)
        BA = edge(B,A,l,r)
        I,X = BA+edge(H,C,z,R)
        P = v*I
        Q = X+2*P
        constraint = {"both":P/P0+Q/Q0-2,"power":P-P0}.get(mode,Q-Q0)
        return (Q if mode == "power" else -P), np.r_[.995*HA-BA,.995*CA-BA,constraint]

    def feasible(q):
        v,a,b,d,e,z,l,r,R = q[:9]
        if mode=="bounded":
            return [l-z,r-l,1.99*v-d/e,a/b-1.01*v,z-q[9],z-q[10]]
        return [l-z,r-l,R-z]

    bounds = [(.6,2.5),(-1,2),(.51,.999),(.5,3),(.5001,.75),
              (-.5,1.5),(.3,6),(2,18),(2,40)]
    start = START+[14]
    if mode == "bounded":
        start = [1.30,1.01,.77,1.425,.55,0,1.9,4.07,28,-1.26,-2.50,.081,.089]
        bounds = [(.6,2),*bounds[1:6],(.3,5),(2,18),(28,28),
                  (-30,-.05),(-30,-.05),(0,1),(0,1)]
    result = minimize(lambda q:evaluate(q)[0], start, method="SLSQP", bounds=bounds,
                      constraints=[{"type":"eq","fun":lambda q:evaluate(q)[1]},
                                   {"type":"ineq","fun":feasible}],options=SETTINGS)
    print(mode, result.message, result.x)


def loss_box():
    def evaluate(q,k,trans):
        v,a,b,d,e,z,l,r,R = q
        H,A,B,C = (v,.5),(a,b),(d,e),(v,1)
        flux = k*(1/e-1/b)
        BA = trans*edge(B,A,l,r)
        di,dx = edge(H,C,R,28)
        I,X = BA+trans*edge(H,C,z,R)
        trim = (Q0-X-2*v*I-flux)/(dx+2*v*di)
        w = [trim]
        for i,j,m in [(H,B,-5),(A,C,-2.5)]:
            pairs = np.stack([edge(i,j,-32,m),edge(i,j,m,z)]).T
            w.extend(np.linalg.solve(pairs,BA+[0,flux]))
        return v*(I+trim*di)/P0-1,np.array(w)

    def feasible(q):
        u,w = evaluate(q,0,.98)
        t,h = evaluate(q,.05,1)
        return np.r_[w-.055,h-.055,.945-w,.945-h]

    bounds = [(1.1,1.8),(.7,1.5),(.7,.96),(1,2),(.51,.65),(-.5,.5),
              (.6,3),(3.5,10),(4,14)]
    result = minimize(lambda q:-evaluate(q,.05,.98)[0], START+[8],
                      method="SLSQP",bounds=bounds,
                      constraints=[{"type":"ineq","fun":feasible}],options=SETTINGS)
    print("loss box",result.message,result.x)


if __name__ == "__main__":
    for objective in ("heat","power","both","bounded"):
        solve(objective)
    loss_box()
