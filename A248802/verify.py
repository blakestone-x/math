#!/usr/bin/env python3
"""Exact, standard-library replay of the A248802 small-factor classification."""
from math import gcd, isqrt

LIMIT = 2383
# p, first periodic index, period, periodic zero residues, early zero indices.
# Periodic residues are absolute indices modulo period, not relative to tail.
HITS = {
    11: (1, 4, (), (0,)),
    13: (2, 2, (1,), ()),
    19: (1, 6, (1,), ()),
    67: (1, 10, (2,), ()),
    79: (0, 12, (3,), ()),
    199: (0, 30, (19,), ()),
    271: (0, 36, (16,), ()),
    463: (0, 30, (5,), ()),
    487: (0, 162, (17,), ()),
    499: (1, 82, (15,), ()),
    523: (1, 84, (22,), ()),
    643: (1, 106, (93,), ()),
    709: (2, 58, (47,), ()),
    823: (0, 68, (17,), ()),
    829: (2, 66, (53,), ()),
    1039: (0, 172, (123,), ()),
    1237: (2, 102, (31,), ()),
    1279: (0, 210, (9,), ()),
    1399: (0, 29, (26,), ()),
    1621: (2, 108, (16,), ()),
    1669: (2, 138, (6,), ()),
    1759: (0, 292, (274,), ()),
    2203: (1, 183, (94,), ()),
    2251: (1, 100, (68,), ()),
    2383: (0, 44, (10,), ()),
}
# Even-index divisibility rules, not yet taking the smallest p.
EVEN = {67: (2,10), 271: (16,36), 523: (22,84), 1399: (26,58),
        1621: (16,108), 1669: (6,138), 1759: (274,292), 2203: (94,366),
        2251: (68,100), 2383: (10,44)}

# Expected lower-prime intersections with each source progression,
# including the predicted prime itself as the always-true condition (0,1).
RULES = {
    1: (10, 2, 67, {67:(0,1)}),
    2: (36,16,271,{67:(1,5),271:(0,1)}),
    3: (84,22,523,{67:(0,5),523:(0,1)}),
    4: (58,26,1399,{67:(2,5),271:(11,18),523:(26,42),1399:(0,1)}),
    5: (138,6,1669,{67:(2,5),1399:(22,29),1669:(0,1)}),
    6: (44,10,2383,{67:(3,5),523:(6,21),1399:(3,29),1669:(25,69),
                      1759:(6,73),2203:(135,183),2383:(0,1)}),
    7: (300,68,2251,{1399:(19,29),2251:(0,1)}),
}


def trial_primes():
    return [p for p in range(3, LIMIT+1, 2)
            if all(p % d for d in range(2, isqrt(p)+1))]


def sieve_primes():
    composite = bytearray(LIMIT+1)
    for p in range(2, isqrt(LIMIT)+1):
        if not composite[p]:
            for j in range(p*p, LIMIT+1, p):
                composite[j] = 1
    return [p for p in range(3, LIMIT+1) if not composite[p]]


def direct(p):
    """Iterate actual remainders x_k=2^(2^k) mod p, no orders used."""
    values, first = [], {}
    x = 2 % p
    while x not in first:
        first[x] = len(values)
        values.append(x)
        x = x*x % p
    s = first[x]
    t = len(values)-s
    assert s+t <= p-1
    early = tuple(i for i in range(s) if (4*values[i]+3) % p == 0)
    tail = tuple(sorted(i % t for i in range(s, s+t)
                        if (4*values[i]+3) % p == 0))
    return (s, t, tail, early)


def order_two(q):
    if q == 1:
        return 1
    assert q % 2 == 1 and q > 1
    x, d = 2 % q, 1
    while x != 1:
        x = 2*x % q
        d += 1
        assert d < q
    return d


def from_orders(p):
    """Independent reduction of exponent modulo the multiplicative order."""
    d = order_two(p)
    s = (d & -d).bit_length()-1
    t = order_two(d >> s)
    def hit(k):
        return (4*pow(2,pow(2,k,d),p)+3) % p == 0
    early = tuple(k for k in range(s) if hit(k))
    tail = tuple(sorted(k % t for k in range(s, s+t) if hit(k)))
    return s,t,tail,early


def restrict(r, m, a, step):
    """Solutions j to a+step*j == r mod m, period derived exactly."""
    g = gcd(step,m)
    if (r-a)%g:
        return None
    f = m//g
    if f == 1:
        return 0,1
    return (((r-a)//g)*pow(step//g,-1,f))%f, f


def small_min(n, primes):
    # Independent modular expression using Fermat's p-1, not the orbit maps.
    return next((p for p in primes
                 if (4*pow(2,pow(2,n,p-1),p)+3)%p==0), None)


def source_domains(k):
    def cover(a,d,exception=None):
        q,r = divmod(k-a,d)
        return r==0 and q>=0 and (exception is None or q%5!=exception)
    one = cover(2,10)
    two = cover(16,36,1)
    three = cover(22,84,0)
    four = cover(26,58) and not (one or two or three)
    five = cover(6,138,2)
    return one,two,three,four,five


def main():
    primes = trial_primes()
    assert primes == sieve_primes() and len(primes)==353
    seen = {}
    cyc = pre = maxs = 0
    for p in primes:
        got = direct(p)
        assert got == from_orders(p), (p,got)
        s,t,per,early = got
        cyc += t
        pre += s
        maxs = max(maxs,s)
        if per or early:
            seen[p] = got
    assert seen == HITS
    print(f"{len(primes)} odd primes through {LIMIT}; {cyc} cycle states, "
          f"{pre} prefix states, maximal prefix {maxs}; both replays agree")
    # Extract all even-index rules, checking early indices separately.
    ev = {}
    for p,(s,t,per,early) in seen.items():
        rows = [restrict(r,t,0,2) for r in per]
        rows = [x for x in rows if x is not None]
        prefix_hits = [k for k in early if k>=2 and k%2==0]
        assert not prefix_hits
        if rows:
            assert len(rows)==1
            r,d = rows[0]
            ev[p] = 2*r,2*d
            assert all(k < 2 or k%2 or k%(2*d)!=2*r for k in range(s))
    assert ev == EVEN
    for p,(r,d) in EVEN.items():
        print(f"even index k>=2: p={p:4d} iff k={r:3d} (mod {d:3d})")
    for i,(b,a,target,expected) in RULES.items():
        intersections = {p: restrict(r,d,a,b) for p,(r,d) in EVEN.items()
                         if p<=target}
        got = {p: rule for p,rule in intersections.items() if rule is not None}
        assert got == expected, (i,got)
        assert got[target] == (0,1)
        print(f"C{i}: " + ', '.join(f"{p}:{r}/{d}" for p,(r,d) in got.items()))

    # Independent witness evaluations and firstness in the source domains.
    assert small_min(0,primes)==11 and small_min(1,primes)==19
    for n in range(52):
        if n%5!=2:
            assert (small_min(138*n+6,primes)!=1669)==(n==51)
    assert small_min(7044,primes)==1399
    for n in range(136):
        k = 44*n+10
        if not any(source_domains(k)):
            assert (small_min(k,primes)!=2383)==(n in (79,135))
    for n,p in ((79,1759),(135,2203),(0,2383)):
        k = 44*n+10
        assert not any(source_domains(k))
        assert small_min(k,primes)==p
    assert small_min(300*19+68,primes)==1399
    print("C5 first failure n=51, a(7044)=1399")
    print("C6 first 1759 and 2203 cases n=79 and 135, at indices 3486 and 5950")
    print("C7 omitted residue n=19 gives a(5768)=1399")
    print("PASS")


if __name__ == "__main__":
    main()
