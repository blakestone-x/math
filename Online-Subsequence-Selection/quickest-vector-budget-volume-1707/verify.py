"""Finite exact diagnostics for quickest online selection. Run: python3 verify.py

No floating point or external packages. The asymptotic claims rely on the proof,
not on the sizes reached in these checks.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import factorial


def lattice(g, ell):
    """Finite analogue: observations 0,...,g-1 in each coordinate.
    Strict increase corresponds to positive costs with residual g-1-z.
    Independently solve one recursion by enumerating every viable acceptance
    subset, the other by the positive-drop equation.
    """
    box = list(product(range(g), repeat=ell))
    m = len(box)

    @lru_cache(None)
    def increasing(j, z):
        if j == 0:
            return F()
        costs = [increasing(j-1, y) for y in box
                 if all(v > u for u, v in zip(z, y))]
        costs = [v for v in costs if v is not None]
        return min(((m+sum(A))/len(A) for i in range(1,len(costs)+1)
                    for A in combinations(costs, i)), default=None)

    @lru_cache(None)
    def budget(j, x):
        if j == 0:
            return F()
        costs = [budget(j-1, tuple(u-v for u, v in zip(x, q)))
                 for q in box if all(0 < v <= u for u, v in zip(x, q))]
        finite = sorted(v for v in costs if v is not None)
        for i in range(1, len(finite)+1):
            v = (m+sum(finite[:i]))/i
            if i == len(finite) or v <= finite[i]:
                assert sum(max(0, v-c) for c in finite) == m
                return v
        return None

    for z in box:
        x = tuple(g-1-u for u in z)
        seen = set()
        for y in box:
            q = tuple((v-u) % g for u, v in zip(z, y))
            assert q not in seen
            seen.add(q)
            feasible = all(0 < v <= u for u, v in zip(x, q))
            assert feasible == all(v > u for u, v in zip(z, y))
            if feasible:
                assert tuple(u-v for u,v in zip(x,q)) == tuple(g-1-v for v in y)
        assert seen == set(box)
        for j in range(1, g+1):
            v = increasing(j, z)
            assert v == budget(j, x)
            assert (v is None) == (j > min(x))
    return (m*m, m*g)


def simplex_checks():
    """Expand in original cost coordinates q_i = h z_i/a_i. With
    T=sum z_i, the gain divided by h is (1-T) minus
    h*((1-T)^2+sum z_i^2/a_i)/2 to first order on the limiting simplex.
    Dirichlet(a_1,...,a_ell,1) has final coordinate 1-T.
    """
    count = slopes = 0
    for ell in range(1, 5):
        for a in product(map(F, ('1/2','1','3/2','2','3')), repeat=ell):
            d, m = sum(a), 1+sum(a)
            par = a+(F(1),)
            def mom(*indices):
                b = list(par)
                v = F(1)
                for i in indices:
                    v *= b[i]/sum(b)
                    b[i] += 1
                return v
            assert mom(ell) == 1/m and mom(ell,ell) == 2/(m*(m+1))
            second = (mom(ell,ell)+sum(mom(i,i)/a[i] for i in range(ell)))/2
            theta = second/mom(ell)
            assert theta == (d+ell+2)/(2*(d+2))
            assert theta - F(1,2) == ell/(2*(d+2))
            ET = sum(mom(i) for i in range(ell))
            ET2 = sum(mom(i,j) for i,j in product(range(ell), repeat=2))
            assert ET == d/m and 1+m*m*(ET2-ET*ET) == 2*m/(d+2)
            count += 1
            for i in range(ell):
                assert mom(i)/a[i] == 1/m
                assert mom(i,ell)/(a[i]*mom(ell)) == 1/(d+2)
                slopes += 1
    print("Dirichlet parameter vectors:", count, "coordinate slopes:", slopes)


# Endpoint arithmetic for real numbers represented by integer/S.
S = 1 << 116
P = 1 << 220


def ceil(a, b):
    return -((-a)//b)


class I:
    def __init__(self, lo, hi=None):
        self.lo, self.hi = lo, lo if hi is None else hi
        assert type(lo) == type(self.hi) == int and lo <= self.hi

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __add__(self, other):
        return I(self.lo+other.lo, self.hi+other.hi)

    def __sub__(self, other):
        return self+(-other)

    def __mul__(self, other):
        a, b = self.lo, self.hi
        c, d = other.lo, other.hi
        p = (a*c, a*d, b*c, b*d)
        return I(min(p)//S, ceil(max(p), S))

    def __truediv__(self, other):
        assert other.lo > 0
        p = list(product((self.lo*S, self.hi*S), (other.lo, other.hi)))
        return I(min(a//b for a,b in p), max(ceil(a,b) for a,b in p))

    def overlap(self, other):
        assert max(self.lo,other.lo) <= min(self.hi,other.hi)

    def near(self, v, tolerance):
        assert max(abs(F(x,S)/v-1) for x in (self.lo,self.hi)) < tolerance

    def decimal_prefix(self):
        # Report only digits shared by the whole interval.
        k = 10**10
        l, u = self.lo*k//S, self.hi*k//S
        assert l == u and self.lo > 0
        return "%d.%010d" % divmod(l, k)


one = I(S)
two = I(2*S)


def small_log(v, b):
    """Bounds on P log(v/b), b<=v<=2b. Use twice the atanh series.
    The omitted positive tail is at most 2 t^k/(k*(1-t^2)) <= 3 t^k/k.
    """
    assert b <= v <= 2*b and b > 0
    a, c = (v-b)*P, v+b
    x, y = a//c, ceil(a,c)
    xx, yy = x*x//P, ceil(y*y,P)
    lo, hi, k = 0, 0, 1
    while y > 4:
        lo += (2*x)//k
        hi += ceil(2*y,k)
        x, y = (x*xx)//P, ceil(y*yy,P)
        k += 2
    return lo, hi+ceil(3*y,k)


log_two = small_log(2,1)


def log_bounds(v,b):
    k = 0
    while v > 2*b:
        b *= 2
        k += 1
    l, u = small_log(v,b)
    return l+k*log_two[0], u+k*log_two[1]


def signs(v,b,d):
    """For G(v) = v - b sum_{r=0}^d h^r/r! - S, h=log(v/b),
    bound P G(v) and upper-bound P v G'(v) by directed rounding.
    """
    hl, hu = log_bounds(v,b)
    l = u = ls = us = P
    for r in range(1,d+1):
        l, u = l*hl//(r*P), ceil(u*hu,r*P)
        ls += l
        us += u
    gl, gu = (v-S)*P-b*us, (v-S)*P-b*ls
    return gl, gu, v*P-b*(ls-l)


def root(b,d,guess):
    """Enclose the homogeneous Bellman root at fixed preceding b.
    G is convex and strictly increasing above b. Newton from above with
    a lower bound for G and an upper bound for G' stays above the root.
    """
    v = b+guess
    while signs(v,b,d)[0] <= 0:
        v += v-b
    for _ in range(200):
        gl, gu, du = signs(v,b,d)
        assert gl > 0 and du > 0
        step = gl*v//du
        if not step:
            assert signs(v-1,b,d)[1] < 0
            return v-1, v
        v -= step
    raise AssertionError("Newton cap")


def uniform(d,n):
    """On a uniform d-cube, log-volume loss s has Gamma(d,1) law.
    Integrate exp(s) and exp(2s) against this law on [0,h]. Compare
    the direct discrete raw second moment with an exponential-clock
    variance recursion: adding independent Exp(1) gaps adds the mean
    to the variance. Both initial boxes have unit volume.
    """
    v = w = raw = one
    delta = S
    for j in range(2,n+1):
        b = v
        # The root increases with the preceding Bellman value.
        v = I(root(b.lo,d,2*delta)[0], root(b.hi,d,2*delta)[1])
        delta = v.hi-b.hi
        assert delta > 0 and v.lo > b.hi
        h = I(log_bounds(v.lo,b.hi)[0]*S//P,
              ceil(log_bounds(v.hi,b.lo)[1]*S,P))
        H = [one]
        for i in range(1,d+1):
            H.append(H[-1]*h/I(i*S))
        J1 = H[d]
        J2 = (v/b)*sum((H[i] if (d-1-i)%2==0 else -H[i]
                        for i in range(d)), I(0)) + (one if d%2==0 else -one)
        p = (one+b*J1)/v
        p.overlap(one-b*sum(H[:-1],I(0))/v)
        assert 0 < p.lo <= p.hi < S
        r, t = J1/p, J2/p
        assert t.lo > (r*r).hi and r.lo > S
        (one/p+b*r).overlap(v)
        gain2 = v*v*p-two*v*b*J1+b*b*J2
        noise = one/(p*p)+b*b*(t-r*r)
        (gain2/p).overlap(noise)
        # A future box of volume z multiplies the clock variance by
        # z^-2, the discrete raw moment by z^-2 plus b*(z^-2-z^-1).
        w = noise+t*w
        raw = (two-p)/(p*p)+two*b*r/p+t*raw+b*(t-r)
        (raw-v*v).overlap(w-v)
        assert w.lo > v.hi
        if j == n//2:
            half = v/I(S*j**d)
    kappa = F(factorial(d), (d+1)**d)
    coeff = F(2*(d+1),d+2)*kappa**2
    mean = v/I(S*n**(d+1))
    var = (w-v)/I(S*n**(2*d+1))
    slope = (v/I(S*n**d) - half - I(S*factorial(d)*(n//2))/I(S*(d+1)**d))/I(
        log_two[0]*S//P,ceil(log_two[1]*S,P))
    goal = kappa*F(d*(d+1),2*(d+2))
    print("dyadic log-slope=%s (limit %s)" % (slope.decimal_prefix(),goal))
    slope.near(goal,F(1,5))
    mean.near(kappa,F(3,20))
    var.near(coeff,F(3,20))
    print("d=%d n=%d scaled mean=%s (limit %s) scaled variance=%s (limit %s)"
          % (d,n,mean.decimal_prefix(),kappa,var.decimal_prefix(),coeff))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("assertions must be enabled")
    checks = [lattice(g,e) for g,e in ((6,1),(4,2),(3,3))]
    print("finite translation tests:", sum(x for x,y in checks),
          "Bellman comparisons:", sum(y for x,y in checks))
    simplex_checks()
    for dim in range(1,5):
        uniform(dim,10000 if dim == 2 else 512)
    print("finite exact diagnostics passed")
