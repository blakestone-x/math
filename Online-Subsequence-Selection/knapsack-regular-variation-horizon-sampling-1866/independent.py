"""Independent finite probes of the moving-scale sampling theorem.

Integer-line symmetric random walks replace heat flow for the first check.
The second check gives rational pullbacks on references g_0(v)=v^(-1/k)+b
and nonzero-area price perturbations of both signs. No limit is tested.
"""
from fractions import Fraction as Q
from collections import defaultdict


def add(a, b, sign=1):
    return {x:a.get(x, 0)+sign*b.get(x, 0) for x in a.keys() | b.keys()
            if a.get(x, 0)+sign*b.get(x, 0)}


def conv(a, b):
    ans = defaultdict(int)
    for x, u in a.items():
        for y, v in b.items():
            ans[x+y] += u*v
    return {x:w for x,w in ans.items() if w}


def walk():
    D2 = {-1:1, 0:-2, 1:1}
    Id = {0:1}
    checks = 0
    for vector in ((1, 3), (2, 0, 1), (1, 3, 2, 4), (0, 0, 5), (4, 2, 0, 6)):
        r = len(vector)
        mass = 2*sum(vector)+5
        T = {0:Q(5, mass)}
        for h, w in enumerate(vector, 1):
            T[h] = T[-h] = Q(w, mass)
        K = {x:sum(w*max(0, h-abs(x)) for h, w in T.items())
             for x in range(-r+1,r)}
        assert conv(K, D2) == add(T, Id, -1)
        assert sum(K.values()) == sum(x*x*w for x,w in T.items())/2
        for profile in ({0:1}, {-1:-1,0:4,2:-3}, {-2:1,1:Q(-13,7),2:3}):
            moving = profile
            q = {}
            for L in range(14):
                q = add(q, conv(D2, moving), -1)
                assert sum(q.values()) == 0
                moving = conv(T, moving)
                assert conv(K, q) == add(profile, moving, -1)
                checks += 1
    print("signed lattice inverse, total mass and telescope:", checks)


def size_cdf():
    checks = outside = 0
    for k in (2, 3, 5, 7):
        for b in (-3, 2):
            for M in (8, 32, 256):
                us = Q(1, M*M-b)
                vs = us**k
                def F0(t):
                    # Exact baseline inverse y0(v)=u/(1+b*u), u=v^(1/k).
                    u = t/(1-b*t)
                    return Q(k,k-1)*u**(k-1)+b*u**k
                for sign in (-1, 1):
                    epsilon = Q(sign, 10000)
                    for i in range(-16, 17):
                        u = us*(1+Q(i,8*k*M))
                        v = u**k
                        dv = k*u**(k-1)
                        x = (v/vs-1)*M
                        dx = dv*M/vs
                        # B=(1-x^2)^2_+, q=-B', P'=B with P(-infinity)=0.
                        B = max(0,1-x*x)**2
                        q = 4*x*max(0,1-x*x)
                        z = min(Q(1), max(Q(-1),x))
                        P = z-Q(2,3)*z**3+z**5/5+Q(8,15)
                        g = 1/u+b+epsilon*M*B
                        w = 1/(dv*u*u)+epsilon*M*M*q/vs
                        A = Q(k,k-1)*u**(k-1)+b*v+epsilon*vs*P
                        # Direct u derivatives versus the price equations.
                        dA = k*u**(k-2)+b*dv
                        dg = -1/(u*u)
                        if abs(x)<=1:
                            dA += epsilon*vs*(1-2*x*x+x**4)*dx
                            dg += epsilon*M*(4*x**3-4*x)*dx
                        assert -dg == w*dv and dA == g*dv
                        t = 1/g
                        assert g > 0 and w > 0 and 0 < A < 1
                        f = -g*g*dA/dg
                        assert t*f/A == g*g/(w*A)
                        assert abs(A/F0(t)-1) <= 100*abs(epsilon)/M
                        t0 = u/(1+b*u)
                        base = (1/u+b)**2 * dv*u*u/F0(t0)
                        assert abs((t*f/A)/base-1) <= 100*abs(epsilon)
                        if x>1:
                            assert A-F0(t) == Q(16,15)*epsilon*vs
                            outside += 1
                        if x < -1:
                            assert A == F0(t)
                        checks += 1
    print("offset-reference pullbacks with signed bumps:", checks)
    print("past-support nonzero CDF shifts:", outside)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    walk()
    size_cdf()
    print("PASS: finite diagnostics, not a substitute for the analytic proof")
