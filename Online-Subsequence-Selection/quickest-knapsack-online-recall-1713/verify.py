"""Finite exact diagnostics. Standard library; run python3 verify.py.
The analytic proof, not extrapolation from these checks, gives the limits.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial


def quantiles():
    """Scaled costs Z before quantile thinning, including split atoms."""
    values = list(map(F, ("0", "1/4", "3/4", "1", "5/4", "2", "30")))
    count = split = tests = 0
    for z in combinations(values, 4):
        for masses in product(range(1,4), repeat=4):
            prob = [F(a,sum(masses)) for a in masses]
            if z[0] >= 1 or sum(a*x for a,x in zip(prob,z)) <= 1:
                continue
            keep, slack = [], F(0)
            for x, a in zip(z,prob):
                if x > 1 and (x-1)*a >= slack:
                    keep.append(slack/(x-1))
                    u = x
                    split += keep[-1] < a
                    break
                keep.append(a)
                slack += (1-x)*a
            s = sum(keep)
            assert 0 < s < 1 and u > 1
            assert sum(a*x for a,x in zip(keep,z)) == s
            assert sum(a*max(0,u-x) for a,x in zip(prob,z)) == s*(u-1)
            law = [(a/s, max(0,1-x), max(0,x-1)) for a,x in zip(keep,z)]
            m = sum(a*d for a,d,p in law)
            assert m > 0 and m == sum(a*p for a,d,p in law)
            count += 1
            for L in (F(1),F(63,64),F(3,4),F(1,4)):
                eps = sum(a*max(0,d-L) for a,d,p in law)/m
                if eps > F(1,32):
                    continue
                B = sum(a*min(d,L)**2 for a,d,p in law)
                assert B >= (1-eps)**2*m*m
                assert any(d >= m/2 and d*sum(a for a,t,p in law if t>=d)
                           >= B/(4*L) for d in {min(v,L) for a,v,p in law})
                for rho in (F(1,8),F(1,4)):
                    def w(p):
                        return 1/(1+rho*p/m)
                    pi = sum(a*w(p) for a,d,p in law)
                    A = sum(a*p*(1-w(p)) for a,d,p in law)
                    assert pi >= 1-rho and A >= rho*m/(1+rho)
                    assert sum(a*p*p*w(p) for a,d,p in law) == m*A/rho
                    g = sum(a*w(p)*(min(d,L)-p) for a,d,p in law)/pi
                    var = sum(a*w(p)*(p-min(d,L)+g)**2 for a,d,p in law)/pi
                    assert g == (A-eps*m)/pi and rho*m/2 <= g <= 4*m/3
                    assert var/g <= 5*B/(rho*m)
                    tests += 1
    print("quantile laws:", count, "split atoms:",split,"drift checks:",tests)


def stopped(n, mass, delta, rho):
    """Exact stopped paths. Scaled costs (0,1/2,3/2); clip the first
    two to the same conservative cost. Propagate integer probability
    numerators using a common denominator at every time.
    """
    low0, low1, high = [F(v,sum(mass)) for v in mass]
    L = F(1,2)
    m = low0+low1/2
    assert m == high/2 and delta <= L
    eps = low0/(2*m)
    assert 0 <= eps < rho/4 <= F(1,16)
    assert (rho/4-eps)**2 == L/(n*m)
    q = low0+low1
    pi = q+high/(1+rho/(2*m))
    p = 1-q/pi
    g, var = L-p, p*(1-p)
    B = q/4
    assert delta >= m/2 and delta*q >= B/(4*L)
    a, b = p.numerator,p.denominator
    active = {0:1}
    weight = 1
    ended = switched = EJ = EK = ES = ES2 = states = 0
    d = g.denominator*2
    for i in range(1,n+1):
        weight *= b
        ended *= b
        switched *= b
        EJ *= b
        EK *= b
        ES *= b
        ES2 *= b
        nxt = defaultdict(int)
        for h, v in active.items():
            # Rejecting the current candidate leaves a safe fallback.
            assert (2*h-i+1)*delta.denominator <= 2*(n-i+1)*delta.numerator
            nxt[h] += v*(b-a)
            nxt[h+1] += v*a
        active = {}
        for h,v in nxt.items():
            states += 1
            # Conservative spending is i/2+h. Retain (n-i)(1-delta).
            stop = (2*h-i)*delta.denominator > 2*(n-i)*delta.numerator
            if i<n and not stop:
                active[h] = v
                continue
            S = h+F(-i,2)+i*g
            Sd = int(d*S)
            assert Sd == d*S
            k = n-i+1 if stop else 0
            if stop:
                switched += v
                assert S > max(n*g/3,L) and k <= 2*S/delta
                assert k <= 6*S*S/(n*g*delta)
            else:
                assert F(i,2)+h <= n
            ended += v
            EJ += i*v
            EK += k*v
            ES += Sd*v
            ES2 += Sd*Sd*v
    assert ended == weight and 0 < switched < weight
    assert ES == 0 and ES2 == d*d*var*EJ
    assert F(EK,weight) <= 30*B/(rho*m*delta)
    ratio = (EJ/pi+EK/q)/(n*weight)
    assert 1 <= ratio <= 1+36*rho/4
    print("stopped-path states:",states,"target:",n,
          "clipping loss:",eps,"normalized online cost in [%d,%d]/1000000"
          % (ratio*10**6//1,ratio*10**6//1+1))


def ideal(p,r,n):
    """Independent DP over acceptance subsets in each state, rather than
    assuming the policy structure. Verify the offline answer also by
    conditioning on the number of lows at time n.
    """
    q = 1-p-r
    assert min(p,q,r)>0
    costs = {(h,b):F(0) if not h or b else None
             for h,b in product((False,True),repeat=2)}
    seen = False
    theta = p/(p+r)
    previous = None
    for j in range(1,n+1):
        new = {}
        for h,b in costs:
            nxt = [costs[h,b],costs[True,b],costs[h,True]]
            candidates = []
            for mask in range(1,8):
                terms = [(prob,z) for i,(prob,z) in enumerate(zip((p,q,r),nxt))
                         if mask >> i & 1]
                if any(z is None for prob,z in terms):
                    continue
                candidates.append((1+sum(prob*z for prob,z in terms)) /
                                  sum(prob for prob,z in terms))
            new[h,b] = min(candidates)
        U = new[False,False]
        W = j+(1-r)**j/r
        A = j+q/r*(1-theta**j)
        assert new[True,False] == W and new[False,True] == new[True,True] == j
        assert min(W,A)-1 <= U <= min(W,A)
        take_high = j>1 and U >= costs[True,False]
        assert not seen or take_high
        if take_high:
            assert W-U == p*previous and W-U <= 1
        else:
            assert U == A
        previous = W-U
        seen = take_high
        costs = new
    residual = sum(comb(n,k)*p**k*q**(n-k)*(1-theta**(n-k))
                   for k in range(n))/r
    assert n+residual == n+((1-r)**n-theta**n)/r <= U
    return n


def words():
    """Recall and reserve policies for every finite three-color word."""
    count = 0
    for word in product(range(3),repeat=8):
        for n in range(1,6):
            first = next((k for k in range(n,9)
                          if 2 in word[:k] or word[:k].count(0)>=n),None)
            chosen = next((k for k in range(n,9)
                           if any(2 in w or not any(w)
                                  for w in combinations(word[:k],n))),None)
            assert first == chosen
            for need in range(1,n+1):
                accepts = nonbargains = 0
                finish = None
                for k,x in enumerate(word,1):
                    if x==2 or nonbargains < n-need:
                        accepts += 1
                        nonbargains += x!=2
                        if accepts==n:
                            finish = k
                            break
                assert finish == next((k for k in range(n,9)
                                      if word[:k].count(2)>=need), None)
                count += 1
    print("finite reserve-policy word tests:",count)


def spacing():
    lam = F(57,100)
    N = 12
    count = quotas = 0
    for i in range(1,41):
        K = N*(i+2)
        l, u = F(1,N)-F(1,4*N**3), F(1,N)+F(1,2*N*N)
        lk, uk = F(1,K)-F(1,4*K**3), F(1,K)+F(1,2*K*K)
        ilo, jhi = F(1,N)-F(1,8*N**3),F(1,N)+F(1,3*N*N)
        assert uk < l < ilo < jhi < u
        assert N*ilo < 1 < (N-1)*l+jhi
        assert (N-1)*u+uk < 1 < (N+1)*l and N*l+lk > 1
        if i>=7:
            assert lam*(1-N*uk)>F(1,2)
        if i<=3:
            for n in range(N,K):
                for lo in range(n+1):
                    # Use the two extremal nonbargain cost choices.
                    assert (lo*l+(n-lo)*jhi <= 1) == (lo == n == N)
                    count += 1
        for n in (range(N+1,K) if i<=4
                  else (N+1,N+2,N+(K-N)//2,K-2,K-1)):
            x=(n*u-1)/(u-uk)
            h=-((-x.numerator)//x.denominator)
            assert n-N <= h <= n
            assert h*uk+(n-h)*u <= 1 < (h-1)*uk+(n-h+1)*u
            quotas += 1
        N = K
    print("scale inequalities:",40,"no-bargain profiles:",count,
          "minimal worst-case quotas:",quotas)


def ratio_bounds():
    def negexp(z):
        partial = sum((-z)**k/factorial(k) for k in range(19))
        return partial-z**19/factorial(19),partial
    p, lam = F(8,25), F(57,100)
    l1,u1 = negexp(lam)
    l2,u2 = negexp(lam/p)
    lo = (lam+min(l1,(1-p)*(1-u2)))/(lam+u1-l2)
    hi = (lam+min(u1,(1-p)*(1-l2)))/(lam+l1-u2)
    assert F(117409,100000)<lo<hi<F(117410,100000)
    assert int(10**11*lo) == int(10**11*hi)
    print("certified exceptional-ratio prefix: 1.%011d"
          % int((lo-1)*10**11))


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("assertions must be enabled")
    quantiles()
    stopped(512,(0,1,1),F(1,4),F(1,4))
    stopped(1143,(1,62,64),F(1,4),F(11,48))
    tests = sum(ideal(F(a,d),F(b,d),20) for d in range(3,13)
                for a in range(1,d-1) for b in range(1,d-a))
    tests += sum(ideal(F(8,25),F(57,100*n),n) for n in (12,36,144))
    print("three-type Bellman targets:",tests,"with four status states each")
    words()
    spacing()
    ratio_bounds()
    print("finite exact diagnostics passed")
