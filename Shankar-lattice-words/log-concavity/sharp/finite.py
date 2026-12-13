"""Sharp-exponent Newton and endpoint certificates. Run with Python 3.10+."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
from hashlib import sha256

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def load(path, digest, m, size):
    data = Path(path).read_bytes()
    assert sha256(data).hexdigest() == digest
    rows = [None]
    for k, line in enumerate(data.splitlines(), 1):
        c = line.split()
        assert int(c[0]) == k
        row = [int(v, 16) for v in c[1:]]
        assert len(row) == min(3*k//2+1, size)
        assert row[0] == 0 and min(row[1:]) > 0
        rows.append(row)
    assert len(rows) == m+1
    return rows


def extend(values, degree, length):
    # Recover the column from consecutive values and verify every extra entry.
    result = values[:degree+1]
    assert len(result) == degree+1
    last = []
    layer = result[:]
    while layer:
        last.append(layer[-1])
        layer = [b-a for a,b in zip(layer,layer[1:])]
    while len(result) < max(length, len(values)):
        for i in range(degree-1,-1,-1):
            last[i] += last[i+1]
        result.append(last[0])
    assert result[:len(values)] == values
    return result


def positive(values):
    n = len(values)
    while values:
        assert values[0] > 0
        values = [b-a for a,b in zip(values,values[1:])]
    return n


def indices(k, j):
    D = 3*k//2-1
    t, r = j+1, 3*k-2*j-2
    assert 1 <= j < D and D-j == r//2 and r % 2 == k % 2
    assert (r == 3) == (k % 2 == 1 and j == D-1)
    assert 3*k+2-2*t == r+2
    return j*(D-j), (j+1)*(D-j+1), r


def polynomial(k, j, left, center, right):
    a, b, r = indices(k, j)
    assert min(left, center, right) > 0
    if r == 3:
        # Compare with (9245/3288) * ((j+1)/j)^(3/2).
        return (3288**2 * j**3 * center**4
                - 9245**2 * (j+1)**3 * (left*right)**2)
    # B^(3/2) <= B(1+B)/2, where B=b/a.
    return 2*a*a*center**2 - b*(a+b)*left*right


full = load("full.txt", "ed0b9b21491e354b8d279c9a004c9c689a10db715e595aa640df98592db1463e", 285, 428)
top = load("top.txt", "c735cf4d7b7aa81f3dffae70e3fa40fd59823c04ebb1bdfa683ef7a8cd4114fb", 586, 103)
assert full[3][1:][::-1] == [1, 10, 16, 6]
assert F(16**2, 10*6) == F(64,15) and F(comb(3,2)**2, comb(3,1)*comb(3,3)) == 3
assert F(64,15)**3 < 3**4 and 2**4 < F(9245,3288)**3 and F(9245,3288)**2 < 8
print("Sharpness at (3,2): R=64/15, B=3")
count = odd = 0
for k in range(1,286):
    row = full[k][1:][::-1]
    assert row[0] == 1 and full[k][:len(top[k])] == top[k]
    D = len(row)-1
    for j in range(1,D):
        a, b, r = indices(k,j)
        # Independent computation using all three binomials and squared ratios.
        den = comb(D,j-1)*comb(D,j+1)
        num = comb(D,j)**2
        assert b*den == a*num
        lhs = row[j]**4 * den**3
        rhs = (row[j-1]*row[j+1])**2 * num**3
        if r == 3:
            assert num*j == 2*(j+1)*den
            # R^2 > (9245/3288)^2 * (B/2)^3
            passed = 8*3288**2*lhs > 9245**2*rhs
            assert passed == (polynomial(k,j,*row[j-1:j+2]) > 0)
            assert passed == ((k,j) != (3,2))
            odd += 1
        else:
            assert lhs > rhs
        count += 1
print("Rows 1..285, total",count,"ordinary 3/2 tests",count-odd,
      "odd penultimate tests",odd,"including one exact exception")

lower = [[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],
                     2*j+1,1100) for j in range(102)]
count = 0
for j in range(1,101):
    for start in (286,287):
        count += positive([
            polynomial(k,j,lower[j-1][k],lower[j][k],lower[j+1][k])
            for k in range(start,start+2*(4*j+5),2)])
print("Positive lower Newton coefficients, j=1..100, two parities",count)

upper = [extend([top[k][r//2+1] for k in range(r+4,587,2)],r,560)
         for r in range(195)]
from math import factorial
lead = {}
for r in (1,3,5):
    layer = upper[r][:r+1]
    for i in range(r):
        layer = [v-u for u,v in zip(layer,layer[1:])]
    lead[r] = F(layer[0], 2**r*factorial(r))
assert lead == {1:F(2), 3:F(43,24), 5:F(137,240)}
assert lead[3]**2/(lead[1]*lead[5]) == F(9245,3288)
print("Leading coefficients at offsets 1,3,5",*(lead.values()))

count = 0
for r in range(2,193):
    start = (286+r%2-r-4)//2
    values = []
    degree = 15 if r == 3 else 2*r+2
    for i in range(start,start+degree+1):
        k = r+4+2*i
        j = (3*k-r-2)//2
        assert r == 3*k-2*j-2
        values.append(polynomial(k,j,upper[r+2][i-1],upper[r][i],upper[r-2][i+1]))
    if r == 3:
        # The degree-15 coefficient vanishes by the limit calculation.
        assert sum((-1)**(15-i)*comb(15,i)*v for i,v in enumerate(values)) == 0
        print("Odd penultimate, positive Newton coefficients",positive(values[:-1]),
              "and degree-15 coefficient zero")
    else:
        count += positive(values)
print("Positive upper Newton coefficients, r=2 and 4..192",count)
assert 97*(430-97)>75*430
print("Coverage margin",97*(430-97)-75*430)


def invexp(x):
    return 1/sum(x**i/factorial(i) for i in range(90))


assert F(1155,10000)**2 > F(1,75)
assert F(76,100)**2/75 < F(152,100) - F(3,2)*F(150,149)
assert F(75,74) < F(102,100)
assert F(22,7)/8 < F(63,100)**2
assert F(7,11)*(1-F(1,64))**2 > F(78,100)**2
assert F(6,100) > F(1155,10000)/2
assert 24*F(506,100)**3*invexp(F(977,1000)*F(494,100)**2)/8 < F(1,10**6)
assert F(3,5)-2*F(977,1000)*F(494,100) < -8
assert F(2*74,2**74) < F(1,10**6)
# Two neighbors of the surplus term.
assert (1-F(2,75))*F(74,76) > F(94,100)
assert F(3,75)+F(2,75**2) < F(41,1000)
assert 4*F(94,100) > F(1931,1000)**2
assert F(75**3,81)*F(8,9)**148 < F(12,1000)**2
assert -2*F(15,10000)+3*F(1,10**6)+F(11,150)*F(12,1000) < 0
print("Tilt, exponential, tail, endpoint and surplus constants pass.")
# a/(1+exp(a)) <= 0.28 by rational interval bounds.
# Beyond 4 the function decreases. On [0,4] underestimate the exponential
# by its positive Taylor polynomial at the left endpoint.
for i in range(4000):
    a = F(i,1000)
    denom = 1 + sum(a**j/factorial(j) for j in range(13))
    assert 100*(a+F(1,1000)) <= 28*denom
assert F(1004,1000)*(1-F(1,300)) > 1
assert F(977,1000) < 1-F(3,150)
print("Count swap constant and cut envelope pass.")
