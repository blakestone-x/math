"""A finite obstruction to the eleventh odd limit and Newton certificates. Run with Python 3.10+."""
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
    for m in range(1,END+2):
        assert (r == 2*m+1) == (k % 2 == 1 and j == D-m)
    assert 3*k+2-2*t == r+2
    return j*(D-j), (j+1)*(D-j+1), r


def polynomial(k, j, left, center, right):
    a, b, r = indices(k, j)
    assert min(left, center, right) > 0
    assert r not in skipped
    # Apply weighted AM-GM to R > theta * X**(P/T).
    theta = limits.get(r,F(1))
    if r in limits:
        a, b = j, j+1
    return (T*theta.denominator*a*a*center**2
            - theta.numerator*b*((2*T-P)*a+(P-T)*b)*left*right)


full = load("full.txt", "ed0b9b21491e354b8d279c9a004c9c689a10db715e595aa640df98592db1463e", 285, 428)
top = load("top.txt", "c735cf4d7b7aa81f3dffae70e3fa40fd59823c04ebb1bdfa683ef7a8cd4114fb", 586, 103)

upper = [extend([top[k][r//2+1] for k in range(r+4,587,2)],r,560)
         for r in range(195)]
P,T=65,34
END=15
lead = {}
for r in range(21,2*END+6,2):
    layer = upper[r][:r+1]
    for i in range(r):
        layer = [v-u for u,v in zip(layer,layer[1:])]
    lead[r] = F(layer[0], 2**r*factorial(r))
    print("Offset",r,"top difference",layer[0],"leading coefficient",lead[r])

skipped = set(range(3,22,2))
limits = {r:lead[r]**2/(lead[r-2]*lead[r+2]) for r in range(23,2*END+2,2)}
assert limits[23]==F(4350485164317641032221703632123075,3692994598196175099201516939559312)
next_ratio = lead[2*END+3]**2/(lead[2*END+1]*lead[2*END+5])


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


isolated = {
    (6,3):(F(8369449,3456899),F(8,5)),
    (8,9):(F(826875,312862),F(5,3)),
    (8,3):(F(92289698,42607215),F(3,2)),
    (4,1):(F(121,21),F(5,2))}
floors = []
for item in [(6,3),23,25,27,(8,9),29,(8,3),31,(4,1)]:
    if type(item)==int:
        floors.append(exponent(limits[item],F(item+1,item-1)))
    else:
        floors.append(exponent(*isolated[item]))
assert all(a+1 < b for a,b in zip(floors,floors[1:]))
assert 8*floors[0] > 15*10**12 and T*(floors[-1]+1) < P*10**12
print("Next edge candidate")
later = exponent(next_ratio,F(END+2,END+1))
print("Next finite candidate, k=10 j=11")
row10 = full[10][1:][::-1]
candidate = F(row10[11]**2,row10[10]*row10[12])
assert candidate == F(16749018724,8173756085)
earlier = exponent(candidate, F(16,11))
assert T*earlier > P*10**12 and earlier+1 < later


count = omitted = ordinary = special = 0
relaxation_failures = []
power_failures = []
for k in range(1,286):
    row = full[k][1:][::-1]
    assert row[0] == 1 and full[k][:len(top[k])] == top[k]
    D = len(row)-1
    for j in range(1,D):
        a, b, r = indices(k,j)
        assert b*comb(D,j-1)*comb(D,j+1) == a*comb(D,j)**2
        left, center, right = row[j-1:j+2]
        count += 1
        if r in skipped or (k,j) in ((2,1),(4,2),(6,2),(4,3)):
            omitted += 1
            continue

        theta = limits.get(r,F(1))
        A,B = (j,j+1) if r in limits else (a,b)
        assert (r not in limits) or b*A*(r-1)==a*B*(r+1)
        if polynomial(k,j,left,center,right) > 0:
            if r in limits: special += 1
            else: ordinary += 1
            continue
        relaxation_failures.append((k,j))
        if (theta.denominator*center**2)**T*A**P <= (theta.numerator*left*right)**T*B**P:
            power_failures.append((k,j))
            ratio, base = F(center**2,left*right), F(b,a)
            print("Exceptional",k,j,"offset",r,"ratio",ratio,"base",base)
            assert r not in limits and isolated[k,j]==(ratio,base)
assert sorted(power_failures)==sorted(isolated)
assert count == omitted + ordinary + special + len(relaxation_failures) == 60492
print("Finite rows through 285, total",count,"omitted",omitted,
      "ordinary",ordinary,"adjusted",special,"power tests",len(relaxation_failures))
print("Failures of polynomial relaxation",relaxation_failures)


# At the join of the two infinite estimates, exploit all the upper data.
extra = 0
for k in range(286,587):
    for r in range(193,202):
        if (k-r)%2:
            continue
        j = (3*k-r-2)//2
        i = r//2+1
        left,center,right = top[k][i+1],top[k][i],top[k][i-1]
        assert r==3*k-2*j-2 and polynomial(k,j,left,center,right)>0
        extra += 1
print("Bridge k=286..586, offsets 193..201",extra)

lower = [[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],
                     2*j+1,1450) for j in range(142)]
count = 0
for j in range(1,141):
    for start in (286,287):
        count += positive([
            polynomial(k,j,lower[j-1][k],lower[j][k],lower[j+1][k])
            for k in range(start,start+2*(4*j+5),2)])
print("Positive lower Newton coefficients, j=1..140, two parities",count)


count = extra = 0
for r in range(2,193):
    if r in skipped:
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
# B^{-P/(2T)} > 1 - .9565 M psi by the mean value theorem.
assert F(P,2*T)**(2*T)*F(149,147)**(2*T-P) < F(1913,2000)**(2*T)
assert F(195,194)<F(150,149)
assert F(75,74)*F(4,3)<F(136,100)
assert F(1913,1000)*F(150,149)+F(136,100)<F(380,100)
assert F(22,7)/8 < F(63,100)**2
assert F(7,11)*(1-F(1,64))**2 > F(785,1000)**2
assert F(6,100) > F(1155,10000)/2
assert 24*F(506,100)**3*invexp(F(977,1000)*F(494,100)**2)/8 < F(1,10**6)
assert F(3,5)-2*F(977,1000)*F(494,100) < -8
assert F(2*74,2**74) < F(1,10**6)
# For a positive correction, t <= k, so L >= 144 and mu >= 95.
assert 142*(430-142)>95*430
assert F(143,142)**3 * F(8,9) < 1
assert (F(4,27)*142**3*F(8,9)**141)**2 < F(3,100000)**2*95**3
assert -2*F(2,100000)+3*F(1,10**6)+F(3,100000) < 0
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

# Phase-sensitive absolute moment. Lower and upper integrate a Taylor
# enclosure of exp(-8 x^2/15) on [0,2], all in exact rational arithmetic.
def integral(m,degree):
    c = (F(3,2)+F(8,45))**2/12
    assert 4*c < 1
    result = F(0)
    for i in range(degree+1):
        j = m+2*i+1
        result += (-F(8,15))**i/factorial(i)*(F(2**j,j)-c*F(2**(j+2),j+2))
    return result


i0 = integral(0,15)
i2 = integral(2,16)
assert i0 > F(305,1000)*F(22,7)
assert F(2,45)*i2 < F(24,1000)*i0
print("Fourier phase constants pass.")
