"""Exact margin checks and small combinatorial controls for the shell cutoff."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb

N = 10**10
h = F(".666")
H = F(".0018")
U = F(81600)
C = F(2154)
assert C**3 <= N and U**2 <= h*N
assert F(2,3) - F(5,N) > h
phi = F(".935")
assert 1-(24*H + F(32,N))/h > phi
assert 3*phi**4*h**3/64 > F(".01058")
q = H/h
rad = 2*q*q + 2/(h*N) + 7/U
assert (7/U)**2 > 4*q*q*rad
assert F(".01012") > 8/U and (F(".01012")-8/U)**2 > rad
assert (7-4)**2 > 4*2
print("frame moment: lower > .01058, upper < .01012")

rho = F(".0016")
assert rho > F(2,N) and ((rho-F(2,N))*C)**3 > F(162,4)
assert 8*rho + 72/(H*N) < F(".013")
xi = F(".06")
assert (xi**2*N)**2 >= (4*20000)**3
e = F("1.00035")
assert 1+F(7,20000) == e
rem = F(".032") - 1/(xi*N)
assert rem > 0 and (4*C*rem)**3 > (8/H)**2
assert 9 > 3*e and (9-3*e)**2 > 32*F("1.032")**2*e
print("common center, usable incidences, radial grid constants: OK")

def check_B(s, a, c, target):
    """B_s(a,c) > target, by cubing only positive expressions."""
    assert 1 <= s <= 8 and a >= H and c >= xi
    d = (1-F(".013")/c)**2 - target
    assert d > 0 and (d*C/9)**3 > (s/(a*c))**2

first = [".0018", ".00245", ".0032", ".004"]
for s, b in enumerate(first[1:], 1):
    a, b = F(first[s-1]), F(b)
    c = h - 2*b + a
    margin = F([".00005", ".000029", ".00011"][s-1])
    check_B(s, a, c, (b-a+margin)/(a*c))
rows = [
    [".004", ".01", ".05", ".15", ".20", ".245"],
    [".245", ".30"], [".30", ".34"], [".34", ".37"], [".37", ".395"],
]
intervals = 0
prev = first[-1]
for s, row in enumerate(rows, 4):
    assert prev == row[0]
    prev = row[-1]
    for left, right in zip(row, row[1:]):
        a, b = F(left), F(right)
        assert a < b
        c = h - (1+F(2,s))*b
        check_B(s, a, c, 1/(s*c) + F(".004"))
        intervals += 1
assert F(rows[0][-1])/4 == F(".06125") > F(".06")
assert F("2.5")*F(rows[0][-1]) + sum(F(row[-1]) for row in rows[1:]) > F("2.01")
small = list(map(F, [".06",".30",".50",".58"]))
for a, b in zip(small, small[1:]):
    c = h - F(".02") - b
    check_B(7, a, c, F(".015")/(a*c))
print("radial prefix checks: 3 forced increments,", intervals, "intervals, 3 short tails")

assert 4**3*64*2 == 8**3*16
assert F("12.7")**3 > 8**3*4
assert F("12.7")/C < F(".0059")
assert 66/(F(".01")**2*N) < F(".00007")
assert F("1.99")*(F(1,2)+F(1,N)) < 1
cap = F("1.98")
def mixture(k, tau, S):
    tau, S = F(tau), F(S)
    d = cap - 2/S - F(".00007")
    assert d > 0 and (d/F(".0059"))**3 > (comb(k+1,2)/(S*tau))**2

mixture(8, ".01", "2.01")
for k in range(4, 8):
    mixture(k, ".01", F(".58")*(k+1)/2)
assert 2*F(".58") == F("1.16")
assert F("2.5")*(F(".58")-F(".02")) + F(".02") == F("1.42")
assert F("1.5")*F(".75") == F("1.125")
assert 2*F(".75") - F(".02") == F("1.48")
mixture(3, ".02", "1.16")
mixture(3, ".01", "1.42")
mixture(2, ".02", "1.125")
mixture(2, ".01", "1.48")
print("9 weighted ordinary mixtures: upper < 1.98, lower > 1.99")

assert 17*F(".945")/2 >= 8 + F(31,N)
assert 1-F(".945")-F(1,N) > F(".054")
assert 1-F(".75")-F(1,N) > F(".249")
assert F(".58")-F(".55") == F(".03")
assert F(".58")/2 == F(".29")
assert F(".58")-F(".22") == F(".36")
assert F(".58")-F(".15") == F(".43")
assert 2*F(".58") == F("1.16")
assert 3*F(".58") - 2*F(".22") == F("1.30")
assert 3*F(".43") == F("1.29")
assert 100**5 <= N and F(".14")*100**4 >= 8000
assert F(".000001")*100**4 >= 1
assert F(".400001") < F(".03")*100
assert 4+F(8,8000) <= F("4.001")
assert F(4,3)*F("4.001")**2 < F("2.78")**3
def exterior(a, b, x, r, c, M, S, p0):
    a, b, x, r, c, M, S = map(F, (a,b,x,r,c,M,S))
    d = 100*M - F("8.002")*(c+F(".000001"))/(a*x)
    assert d > 0 and d**3*b*r*c*c > F("2.78")**3
    if p0 is None:
        assert 2/S + M/2 < cap
    else:
        d = cap - 2/S - 4*M/9 - F(".00007")
        assert d > 0 and d**3*p0 > F(".0059")**3

exterior(".55",".55",".55",".054",".4",".28","1.10",None)
exterior(".22",".22",".29",".249",".14",".46","1.16",F(".22")**4)
exterior(".15",".15",".36",".249",".14",".53","1.30",F(".15")**4)
exterior(".43",".03",".43",".249",".4",".45","1.29",F(".43")**2*F(".03")**2)
print("4 exterior mixtures: mixed < .28, .46, .53, .45; total < 1.98")

# Finite controls only. Enumerate every increasing and decreasing pairing
# of three selected columns on rectangular blocks up to length 8.
tests = 0
for b1, b2 in product(range(3,9), repeat=2):
    nmono = 0
    for a, b in product(combinations(range(b1),3), combinations(range(b2),3)):
        for p in permutations(b):
            if p[0] < p[1] < p[2] or p[0] > p[1] > p[2]:
                nmono += 6
            tests += 1
    assert nmono == 12*comb(b1,3)*comb(b2,3)
    assert 3*4*nmono <= 4*((b1-1)*(b2-1))**3
print("monotone triple diagnostics:", tests)

# Exhaust small cyclic refinements, allowing discarded sites and arc cuts
# across the wrap. Count runs in the two resulting linear lists.
tests = 0
for m in range(3,10):
    for t in range(1,m+1):
        lab = [j*t//m for j in range(m)]
        for l, r in combinations(range(m),2):
            for mask in range(1<<m):
                runs = 0
                for arc in (list(range(l,r)), list(range(r,m))+list(range(l))):
                    keep = [lab[j] for j in arc if mask>>j & 1]
                    runs += bool(keep) + sum(a != b for a,b in zip(keep,keep[1:]))
                assert runs <= t+2
                tests += 1
print("cyclic refinements with deletions:", tests)
