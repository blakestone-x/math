"""Reproduce with python3 check.py. All assertions use rational arithmetic."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from random import Random
from recover import recover


def reference(d, T, obs, E):
    # Independent direct implementation in absolute arrival coordinates.
    n = len(obs)
    h = (T-d)/n
    mesh = [d+i*h for i in range(n+1)]
    rho = h*h/T**3
    b = 4000/T
    law = {}
    for i in reversed(range(n)):
        y = max(0, obs[i])
        b = b/(1+h*b/2)+y
        v = mesh[i+1]
        pred = dict(law)
        pred[v] = pred.get(v,0)+y
        for x,p in law.items():
            for z,q in law.items():
                r = x+z-v
                pred[r] = pred.get(r,0)-h*p*q/2
        cells = mesh[i:-1]
        cdf = [sum(p for r,p in pred.items() if r <= u) for u in cells]
        levels = sorted(max(0, min(b+E, y)) for y in cdf)
        law = {}
        last = 0
        for u, value in zip(cells, levels):
            y = (value//rho)*rho
            if y > last:
                law[u] = y-last
            last = y
    # Reconstruct the missing first moment and cap at the endpoint.
    t = {u-d:(u-d)*y for u,y in law.items()}
    t[T-d] = 1-sum(t.values())
    w = {x:min(x*x,1)*v for x,v in t.items()}
    z = sum(w.values())
    out = []
    prev = F(0)
    for x in sorted(w):
        cdf = min(1,sum(v for y,v in w.items() if y <= x)/z) if z > 0 else int(x==T-d)
        if cdf > prev:
            out.append((x/(1+x),cdf-prev))
        prev = cdf
    return out


def audit():
    count = 0
    for target in combinations_with_replacement(range(4),4):
        for readings in product(range(-1,5),repeat=4):
            adj = sorted(max(0,min(3,v)) for v in readings)
            dist = lambda a: sum(abs(x-y) for x,y in zip(a,target))
            assert dist(adj) <= dist(readings)
            count += 1
    print("Exact cumulative correction tests",count)
    rng = Random(259)
    count = 0
    for n in (6,7,9,12,16):
        for _ in range(15):
            obs = [F(rng.randrange(-3,15),rng.choice((2,13,47))) for _ in range(n)]
            d,T,E = F(1,2),F(2),F(1,20)
            clipped,full = recover(d,T,obs,E)
            assert clipped == reference(d,T,obs,E)
            assert full == [(x+F(1,6),v) for x,v in clipped]
            for law in [clipped,full]:
                assert sum(v for _,v in law) == 1
                assert all(0 <= x <= 1 and v > 0 for x,v in law)
            count += 1
    print("Exact grid comparisons, including off-model stress inputs",count)
    # The two indistinguishable extremes have distance twice the radius.
    for T in range(1,101):
        p = F(T,T+1)
        mid = (1+p)/2
        assert mid-p == 1-mid == F(1,2*(T+1))
    print("Exact horizon midpoint tests",100)


def experiment():
    # For mu = delta_0 the analytic survival measure is 4 dt/t^2.
    # Distances to delta_0 are first moments in the p coordinate.
    print("delta   n   E   clipped distance   full distance")
    for d in (F(1,4),F(1,8),F(1,16)):
        for n in (64,256):
            T = F(2)
            h = (T-d)/n
            obs = [4/(d+i*h)-4/(d+(i+1)*h) for i in range(n)]
            for E in (F(0), F(1,100)):
                y = [q+(-1)**i*E/n for i,q in enumerate(obs)]
                assert sum(abs(a-b) for a,b in zip(y,obs)) == E
                clip, full = recover(d,T,y,E)
                errors = [sum(p*v for p,v in law) for law in (clip,full)]
                assert errors[1]-errors[0] == F(1,6)
                print(d,n,E,*("%.7f"%v for v in errors))


def shifted_experiment():
    # Time translation by one of the beta=2 profile. The target is
    # proportional to 4 x min(1,x^2) exp(-2x) dx, clipped at T=2.
    # CDF distance quadrature here uses floating point for diagnostics only.
    from math import exp
    from bisect import bisect_right
    from itertools import accumulate

    def integral(x):
        def part(z):
            return exp(-2*z)*(2*z**3+3*z*z+3*z+1.5)
        if x <= 1:
            return 1.5-part(x)
        return 1.5-part(1)+3*exp(-2)-(2*x+1)*exp(-2*x)

    Z = 1.5-6.5*exp(-2)
    print("Shifted profile: delta, n, total input noise, approximate clipped W1")
    for d in (F(1,4), F(1,16), F(1,32)):
        for n in (128,256):
            T = F(2)
            h = (T-d)/n
            obs = [4/(1+d+i*h)-4/(1+d+(i+1)*h) for i in range(n)]
            E = F(1,100)
            clip,_ = recover(d,T,[v+(-1)**i*E/n for i,v in enumerate(obs)],E)
            sites = [float(p) for p,v in clip]
            cdf = [0]+list(accumulate(float(v) for p,v in clip))
            error = 0.0
            for i in range(40000):
                u = (i+0.5)/60000
                error += abs(integral(u/(1-u))/Z-cdf[bisect_right(sites,u)])
            print(d,n,E,"%.7f"%(error/60000))


if __name__ == "__main__":
    audit()
    experiment()
    shifted_experiment()
