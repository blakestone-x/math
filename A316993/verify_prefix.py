"""Exact finite checks for prefix.md. Standard Python 3; no network."""
from functools import lru_cache
from fractions import Fraction

if not __debug__:
    raise SystemExit("Run without -O: the checks use assertions.")


@lru_cache(maxsize=100_000)
def digits(n, b):
    assert n > 0 and 2 <= b <= 36
    out = ""
    while n:
        n, r = divmod(n, b)
        out = "0123456789abcdefghijklmnopqrstuvwxyz"[r] + out
    return out


def direct(s, b):
    # A proper prefix is no more than (s+x)/b, hence x <= s/(b-1).
    return {x for x in range(1, s // (b - 1) + 1)
            if digits(s + x, b).startswith(digits(x, b))}


def arithmetic(s, b):
    choices = set()
    d = b - 1
    while d <= s:
        x, r = divmod(s, d)
        choices.add(x)
        if not r and x > 1:
            choices.add(x - 1)
        d = b * d + b - 1
    return choices


def compare(s, b):
    legal = direct(s, b)
    assert legal == arithmetic(s, b)
    return legal


def sequence(seed, b, length):
    terms = [seed]
    while len(terms) < length:
        choices = compare(sum(terms), b).difference(terms)
        if not choices:
            break
        terms.append(min(choices))
    return terms


checks = 0
for b in range(2, 13):
    for s in range(1, 1001):
        compare(s, b)
        checks += 1
print("Direct digits vs. prefix intervals:", checks, "sums/bases")

# OEIS data rows S,T,U, A316993 rev. 11 and A316918 rev. 9 respectively.
binary = [2,1,3,5,10,6,8,4,12,7,19,11,29,16,18,21,24,13,69,39,45,51,27,14,30,
          15,33,17,36,9,84,96,110,28,60,31,32,68,35,75,80,20,42,43,22,94,48,50,
          25,52,26,55,57,58,125,64,66,142,73,37,77,79,40,41,175,44]
decimal = [61,6,7,8,9,10,1,11,12,13,15,16,18,20,2,23,25,28,31,3,35,39,43,4,48,
           54,5,60,67,74,83,92,102,113,126,140,14,157,174,17,196,19,220,22,246,
           24,276,27,310,345,34,387,430,477,530,53,595,661,66,742,75,833,84,85,
           944,95,96,97,98,99,100,101,1125,1250,1389,1544]
assert sequence(2, 2, len(binary)) == binary
assert sequence(61, 10, len(decimal)) == decimal
assert sum(binary[:2]) == 3 and sum(decimal[:28]) == 607
print("Listed locally greedy terms match: binary", len(binary), "decimal", len(decimal))


def terminals(a):
    """Exhaust all choices, stopping at first guaranteed continuation or death."""
    s = sum(a)
    if s // 9 > max(a[0], 8):
        yield a, True
        return
    choices = compare(s, 10).difference(a)
    if not choices:
        yield a, False
    for x in sorted(choices):
        yield from terminals(a + [x])


small = [t for seed in range(1, 60) for t in terminals([seed])]
assert all(not ok for _, ok in small)
assert len(small) == 64 and max(sum(a) for a, _ in small) == 80
print("Seeds 1..59:", len(small), "dead histories, maximum terminal sum", 80)

fork = [60,6,7,8,9,10,1,11,12,13,15,16,18,20,2,23,25,28,31,3,35,39,43]
assert sequence(60, 10, 100) == fork + [4,48,54,5]
assert sum(fork) == 435
outcomes = [(a[len(fork):], sum(a), ok) for a, ok in terminals(fork)]
assert outcomes == [([4,48,54,5], 546, False), ([48,4,54,5], 546, False),
                    ([48,53,5], 541, False), ([48,53,59], 595, True)]
assert next(a for a, ok in terminals([60]) if ok) == fork + [48,53,59]
assert compare(546, 10) == compare(541, 10) == {5,60}
assert min(compare(595, 10).difference(fork + [48,53,59])) == 66
print("At 435 (tail, total, guaranteed continuation):", outcomes)

# Exact checks of all ideal margins, rounding bounds and telescoping inequalities.
cases = 0
for b in range(2, 37):
    L = b + 1
    for d in range(1, 61):
        D, F, G = [b**j - 1 for j in (d, d+1, d+2)]
        assert F*F - D*G == (D+1)*(b-1)**2 >= D
        assert G - (F*F - D*G) == (D+1)*(2*b-1)-1 >= D
        assert F*(b**(d-1)-1) < D*D
        C = 8*L**6*2
        for S in (C*D*D+1, C*D*D+F-1, C*D*D+F*G-1):
            H = Fraction(S, D)
            x, y = S//F, S//G
            assert max(x, y) < H-1 and min(x,y) > G
            for P in (D*x, D*(x+1)):
                z = P//F
                assert G < z < x
                assert min(x,y,z) >= H*Fraction(D*D, F*F)-2
                for lower, upper, denom, scale in (
                    (P, P+x, F, Fraction(1)),
                    (D*z, D*z+z, D, Fraction(D,F)),
                    (D*(z+1), D*(z+1)+z, D, Fraction(D,F))):
                    ideal = [scale*S*t for t in
                             (Fraction(D,F), Fraction(F,G), Fraction(D+1,F))]
                    assert min(ideal[1]-ideal[0], ideal[2]-ideal[1]) >= H/L**4
                    assert lower < denom*y <= denom*(y+1) < upper
                    for mid in (denom*y, denom*(y+1)):
                        triple = (lower, mid, upper)
                        assert max(abs(u-v) for u,v in zip(triple, ideal)) <= 2*L*D
                        cases += 1
print("Two-gap rounding endpoint checks:", cases)
print("PASS (finite checks only)")
