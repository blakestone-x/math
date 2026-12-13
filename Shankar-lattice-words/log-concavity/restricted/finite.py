"""Restricted descent exponents and Newton certificates. Run with Python 3.10+."""
from fractions import Fraction as F
from math import comb, factorial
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
    for m in (1,2,3,4):
        assert (r == 2*m+1) == (k % 2 == 1 and j == D-m)
    assert 3*k+2-2*t == r+2
    return j*(D-j), (j+1)*(D-j+1), r


def polynomial(k, j, left, center, right):
    a, b, r = indices(k, j)
    assert min(left, center, right) > 0
    assert r != 3
    # R > theta * X(1+3X)/4, with X=b/a or (j+1)/j.
    theta = limits.get(r,F(1))
    if r in limits:
        a, b = j, j+1
    return (4*theta.denominator*a*a*center**2
            - theta.numerator*b*(a+3*b)*left*right)


full = load("full.txt", "ed0b9b21491e354b8d279c9a004c9c689a10db715e595aa640df98592db1463e", 285, 428)
top = load("top.txt", "c735cf4d7b7aa81f3dffae70e3fa40fd59823c04ebb1bdfa683ef7a8cd4114fb", 586, 103)

upper = [extend([top[k][r//2+1] for k in range(r+4,587,2)],r,560)
         for r in range(195)]
lead = {}
for r in (3,5,7,9,11,13):
    layer = upper[r][:r+1]
    for i in range(r):
        layer = [v-u for u,v in zip(layer,layer[1:])]
    lead[r] = F(layer[0], 2**r*factorial(r))
    print("Offset",r,"top difference",layer[0],"leading coefficient",lead[r])

limits = {r:lead[r]**2/(lead[r-2]*lead[r+2]) for r in (5,7,9)}
assert limits == {5:F(12612768,6555995), 7:F(2789469147,1715044912),
                  9:F(2748504776380,1862834171643)}
next_ratio = lead[11]**2/(lead[9]*lead[13])
assert next_ratio == F(1796915573306919,1298811411973240)
for r,theta in limits.items():
    print("Offset",r,"limit",theta,"base",F(r+1,r-1))


def log_bounds(x):
    # 2 atanh(z) with the positive remainder bounded geometrically.
    z = (x-1)/(x+1)
    assert 0 < z < 1
    lo = sum(2*z**i/i for i in range(1,302,2))
    return lo, lo + 2*z**303/(303*(1-z*z))


def exponent(r, b):
    x, X = log_bounds(r)
    y, Y = log_bounds(b)
    scale = 10**12
    n = scale*x//Y
    assert n*Y < scale*x and scale*X < (n+1)*y
    print("Ratio",r,"base",b,"floor at 12 places",n)
    return n


floors = [exponent(F(9),F(4)),exponent(limits[5],F(3,2)),
          exponent(limits[7],F(4,3)),exponent(F(147,44),F(2)),
          exponent(limits[9],F(5,4))]
assert 4*exponent(next_ratio,F(6,5))>7*10**12
assert all(a+1 < b for a,b in zip(floors,floors[1:]))
assert 3*(floors[1]+1)<5*10**12 and 4*(floors[-1]+1)<7*10**12

assert full[2][1:][::-1] == [1,3,1]
assert full[3][1:][::-1] == [1,10,16,6]
assert full[4][1:][::-1] == [1,22,84,96,30,1]
count = omitted = ordinary = special = 0
relaxation_failures = []
for k in range(1,286):
    row = full[k][1:][::-1]
    assert row[0] == 1 and full[k][:len(top[k])] == top[k]
    D = len(row)-1
    for j in range(1,D):
        a, b, r = indices(k,j)
        den = comb(D,j-1)*comb(D,j+1)
        num = comb(D,j)**2
        assert b*den == a*num
        den, num = a, b  # The ratio was checked with all three binomials.
        left, center, right = row[j-1:j+2]
        count += 1
        if r == 3:
            omitted += 1
            continue
        if polynomial(k,j,left,center,right) <= 0:
            relaxation_failures.append((k,j))
        if (k,j) in [(2,1),(4,2),(3,1)]:
            R,B = F(center**2,left*right), F(num,den)
            if (k,j) == (2,1):
                assert R == 9 and B == 4 and r == 2
            elif (k,j) == (4,2):
                assert R == F(147,44) and B == 2 and r == 6
            else:
                assert r == 5 and R == F(25,4) and B == 3 and R**3 > B**5
            print("Isolated comparison",k,j,"ratio",R,"base",B)
        elif r in limits:
            theta = limits[r]
            assert num*j*(r-1) == den*(j+1)*(r+1)
            assert ((theta.denominator*center**2)**4*j**7 >
                    (theta.numerator*left*right)**4*(j+1)**7)
            special += 1
        else:
            assert center**8 * den**7 > (left*right)**4 * num**7
            ordinary += 1
assert relaxation_failures == [(2,1),(3,1),(4,2),(5,2)]
assert count == omitted + ordinary + special + 3 == 60492
print("Finite rows through 285, total",count,"omitted",omitted,
      "ordinary",ordinary,"adjusted",special,"isolated",3)
print("Failures of polynomial relaxation",relaxation_failures)

lower = [[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],
                     2*j+1,1100) for j in range(102)]
count = 0
for j in range(1,101):
    for start in (286,287):
        count += positive([
            polynomial(k,j,lower[j-1][k],lower[j][k],lower[j+1][k])
            for k in range(start,start+2*(4*j+5),2)])
print("Positive lower Newton coefficients, j=1..100, two parities",count)


count = extra = 0
for r in range(2,193):
    if r == 3:
        continue
    start = (286+r%2-r-4)//2
    values = []
    degree = 2*r+2
    for i in range(start,start+degree+1):
        k = r+4+2*i
        j = (3*k-r-2)//2
        assert r == 3*k-2*j-2
        values.append(polynomial(k,j,upper[r+2][i-1],upper[r][i],upper[r-2][i+1]))
    if r in limits:
        # Exact leading cancellation.
        assert sum((-1)**(degree-i)*comb(degree,i)*v for i,v in enumerate(values)) == 0
        n = positive(values[:-1])
        print("Offset",r,"positive coefficients",n,"then leading zero")
        extra += n
    else:
        count += positive(values)
print("Upper Newton coefficients, ordinary",count,"adjusted",extra)
assert 97*(430-97)>75*430
print("Coverage margin",97*(430-97)-75*430)


def invexp(x):
    return 1/sum(x**i/factorial(i) for i in range(90))


assert F(1155,10000)**2 > F(1,75)
assert F(89,100)**2/75 < F(178,100) - F(7,4)*F(150,149)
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
# Improved surplus bound using t>=102 and mu>=75.
assert (F(11,1350)*102**4*F(8,9)**101)**2 < F(1,5000)**2 * 75**5
assert -2*F(4,10000)+3*F(1,10**6)+F(1,5000) < 0
# Gaussian, middle and final Fourier pieces for tilted variance >=4.
assert F(22,7)/18 < F(418,1000)**2
assert F(86,100)**2 < F(3,4)
assert invexp(F(2))/(F(86,100)*F(314,100)*2)<F(26,1000)
assert F(2,3)*invexp(F(6))<F(2,1000)
assert 418+26+2 < 450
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
