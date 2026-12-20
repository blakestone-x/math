"""Rational ancillary checks for the dynamical cut bound. No external packages."""
from fractions import Fraction as Q
from itertools import permutations, product

if not __debug__:
    raise RuntimeError("Enable assertions.")

def exp_bounds(x):
    # On [0,4], bound the tail after degree 50 by a geometric series.
    assert 0 <= x <= 4 and isinstance(x, Q)
    total = term = Q(1)
    for k in range(1, 51):
        term *= x/k
        total += term
    return total, total + term*x/51/(1-x/52)

def constants():
    assert exp_bounds(Q('1.79'))[1] < 6
    assert Q('1.79')*(Q(1,6)-Q(1,72)) > Q('0.27')
    assert Q(22,7)**2/6 < Q(33,20)
    for z,r in product([Q(0),Q(1,4)],[0,1]):
        left = Q('0.27')*(1-z)-z*(1+r)/6
        assert left > 0
        assert 4*left*(2-Q(1,4)*(1-r)) > Q(33,20)*(1-z)**2
    x, y = Q('3.24363'), Q('3.24364')
    a, b = exp_bounds(x)
    c, _ = exp_bounds(y)
    # The critical equation x*tanh(x/2)=3 has increasing left side.
    assert x*(b-1)/(b+1) < 3 < y*(c-1)/(c+1)
    upper_K = Q(9,4)*y**3*a/(1+a)**2
    assert 6*upper_K/99**2 < Q('0.001700')
    print('Three unit probes, 99% floor, cycle power upper < 0.001700.')

def identities():
    n = 0
    for h in [Q(1,7), Q(1), Q(11)]:
        for rho in [Q(1,3),Q(1,2),Q(4,5),Q(99,100)]:
            gap = 1-rho
            TH, TC, Delta = 1+h, h, Q(1)
            g = 1/TC-1/TH
            c = 2*h*rho/(3*gap)
            lam = h+c
            b = Delta/TH*(1-h/lam)
            assert b >= Delta/(4*TH)
            assert 1-b/(rho*Delta/TH) == h/(3*lam)
            assert TC/(6*g*lam*c*c)*(3*lam/h) == Q(9,8)*TH/TC*Delta**2*gap**2/rho**2
            for x in [h/10,h,h+Q(1,3),h+1,h+2,h+100]:
                level = lam*(lam+1)/(lam+min(1,max(0,x-h)))
                assert 0 <= level-lam <= lam*max(0,(h+1-x)/x)
                if h <= x <= h+1:
                    assert (c+x)*level == lam*(lam+1)
                n += 1
    print('Storage and support algebra passed at',n,'rational inputs.')

def stress():
    # Different directed permutations at one energy on four unit-mode terminals.
    # Extrema of occupation orderings and ties are both sampled.
    n = 0
    for f in product(range(3), repeat=4):
        for perm in permutations(range(4)):
            j = [f[i]-f[perm[i]] for i in range(4)]
            assert sum(j)==0
            for mask in range(1,15):
                side = {i for i in range(4) if mask >> i & 1}
                cap = sum(max(0,f[i]-f[k]) for i in side for k in range(4) if k not in side)
                assert sum(j[i] for i in side) <= cap
                n += 1
    print('Directed routing subset tests passed:',n)

if __name__ == '__main__':
    constants()
    identities()
    stress()
