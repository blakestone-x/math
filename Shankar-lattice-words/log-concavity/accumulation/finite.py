"""Checkpoint 17. Finite, log interval and Newton certificates. Run with Python 3.10+."""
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



from schedule import (A, initial, isolated, odd, columns, Q, lead, limit, ratio,
                      SCALE, floor, differences)
from functools import cache
from math import lcm

skipped = set(range(3,36,2))

def indices(k, j):
    D = 3*k//2-1
    r = 3*k-2*j-2
    assert 1 <= j < D and D-j == r//2 and r % 2 == k % 2
    return j*(D-j), (j+1)*(D-j+1), r


def parameters(k,j):
    a,b,r=indices(k,j)
    assert r not in skipped
    if r in odd:
        assert (k%2==1 and j*(r-1)==2*a and (j+1)*(r+1)==2*b)
        return j,j+1,limit(r)[0], F(387,200) if r<45 else A
    return a,b,F(1),A


@cache
def weights(e,m):
    # Taylor polynomial for (1-u)^(2-e), cleared denominators.
    w=[F(1)]
    for i in range(1,m+1):
        w.append(w[-1]*(i-1-(2-e))/i)
    assert 1<e<2 and m>=2 and max(w[1:])<0
    d=lcm(*(x.denominator for x in w))
    return d,[int(d*x) for x in w]


def polynomial(a,b,theta,e,left,center,right,m=2):
    assert min(left,center,right)>0 and 0<a<b
    d,w=weights(e,m)
    poly=sum(c*(b-a)**i*b**(m-i) for i,c in enumerate(w))
    return (d*theta.denominator*a*a*b**(m-2)*center**2
            -theta.numerator*poly*left*right)


full = load("full.txt", "ed0b9b21491e354b8d279c9a004c9c689a10db715e595aa640df98592db1463e", 285, 428)
top = load("top.txt", "c735cf4d7b7aa81f3dffae70e3fa40fd59823c04ebb1bdfa683ef7a8cd4114fb", 586, 103)
high = load("extend.txt", "94f9f641143567288cd2518a3328d2c1d402ba685466da00f20bf31760b80b89", 622, 106)
for k in range(1,587):
    assert high[k][:len(top[k])]==top[k]
print("Upper data extension agrees on all 586 rows.")
MAX=204
upper = [extend([high[k][r//2+1] for k in range(r+4,len(high),2)],r,600)
         for r in range(MAX+3)]
for r in (4,6,8,10,35,37,39,41,43,45,47):
    value=list(differences(upper[r][:r+1]))[-1]
    assert value==lead(r)*2**r*factorial(r)
    print('Leading difference at r',r,'is',value)
for r in columns:
    assert min(columns[r])>0
    for n in range(7,len(high)//2+1):
        assert high[2*n][1+r//2]==Q(r,n)
    print('Column at r',r,'from n=7',columns[r])
for r in odd:
    assert floor(*limit(r))+1 < (F(387,200) if r<45 else A)*SCALE

count = omitted = ordinary = adjusted = special = 0
relaxed = []
exceptions = []
for k in range(1,286):
    row = full[k][1:][::-1]
    assert row[0]==1 and full[k][:len(top[k])]==top[k]
    D = len(row)-1
    for j in range(1,D):
        a,b,r=indices(k,j)
        assert b*comb(D,j-1)*comb(D,j+1)==a*comb(D,j)**2
        count += 1
        if r in skipped or (k,j) in initial:
            omitted += 1
            continue
        if r in (6,8) and k>=14:
            special += 1
            continue
        a,b,theta,e=parameters(k,j)
        left,center,right=row[j-1:j+2]
        if polynomial(a,b,theta,e,left,center,right)<=0:
            relaxed.append((k,j))
            if F(center**2,left*right)**e.denominator <= theta**e.denominator*F(b,a)**e.numerator:
                exceptions.append((k,j))
                assert r not in odd and (k,j) in isolated,(k,j,r)
                continue
        if r in odd:adjusted+=1
        else: ordinary+=1
assert sorted(exceptions)==sorted(isolated)
assert count==omitted+special+ordinary+adjusted+len(exceptions)==60492
print('Rows through 285, total',count,'omitted',omitted,'two even bands',special,
      'ordinary',ordinary,'adjusted',adjusted,'exceptions',len(exceptions))
print('Power checks after quadratic relaxation',len(relaxed),relaxed)
print('Exceptional singletons',exceptions)

lower = [[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],
                     2*j+1,1450) for j in range(142)]
count = 0
for j in range(1,141):
    for start in (286,287):
        count += positive([
            polynomial(*parameters(k,j),lower[j-1][k],lower[j][k],lower[j+1][k])
            for k in range(start,start+2*(4*j+5),2)])
print('Positive lower Newton coefficients, j=1..140, two parities',count)

count = extra = 0
for r in range(2,MAX+1):
    if r in skipped or r in (6,8):
        continue
    start = (286+r%2-r-4)//2
    values = []
    degree = 2*r+4
    for i in range(start,start+degree+1):
        k = r+4+2*i
        j = (3*k-r-2)//2
        assert r == 3*k-2*j-2
        values.append(polynomial(*parameters(k,j),upper[r+2][i-1],upper[r][i],upper[r-2][i+1],4))
    if r in odd:
        assert list(differences(values))[-1] == 0
        n=positive(values[:-1])
        print('Offset',r,'positive coefficients',n,'then leading zero')
        extra+=n
    else:
        try:count+=positive(values)
        except AssertionError:
            print('FAILED OFFSET',r)
            raise
print('Upper Newton coefficients, ordinary',count,'adjusted',extra)


# E4 at k=922 and thereafter. Keep all terms through cubic order.
e = F(1936324493,10**9)
assert floor(*limit(8))+1 < e*SCALE
values = [polynomial(3*n-5,3*n-4,limit(8)[0],e,Q(10,n),Q(8,n),Q(6,n),3)
          for n in range(461,461+20)]
assert list(differences(values))[-1]==0
print('E4 from n=461 positive coefficients',positive(values[:-1]),'then leading zero')


# E3 monotonicity by exact polynomial derivative, independent of SymPy.
def derivative(r,n):
    # Leibniz rule on the falling factorial products.
    z=n-7
    term,slope=F(1),F(0)
    value=0
    for i,w in enumerate(columns[r]):
        value+=w*slope
        term,slope=term*(z-i)/(i+1),(slope*(z-i)+term)/(i+1)
    return value


def derivative_test(n):
    left,center,right=Q(8,n),Q(6,n),Q(4,n)
    j=3*n-4
    A1 = (2*derivative(6,n)*left*right-center*derivative(8,n)*right
          - center*left*derivative(4,n))
    return 10*j*(j+1)*A1 + 57*left*center*right


# Degree at most 19. Nonnegative Newton coefficients imply positivity
# at integer points but do not control signs between them. Test power
# coefficients after conversion from the falling-factorial basis.
def powers(newton):
    result=[]
    for i in range(len(newton)-1,-1,-1):
        y=[F(0)]*(len(result)+1)
        for t,v in enumerate(result):
            y[t]-=v*i/(i+1)
            y[t+1]+=v/(i+1)
        y[0]+=newton[i]
        result=y
    return result


for r in columns:
    poly=powers(columns[r])
    assert min(poly)>0 and sum(a*20**i for i,a in enumerate(poly))==Q(r,27)
print("All four edge columns have positive coefficients in powers of n-7.")

coeff=powers(list(differences([derivative_test(n) for n in range(7,27)])))
assert min(coeff)>=0 and coeff[0]>0
assert sum(a*20**i for i,a in enumerate(coeff))==derivative_test(27)
print('E3 shifted derivative polynomial, ascending powers',*[str(x) for x in coeff])
assert 97*(430-97)>75*430
print('Coverage margin',97*(430-97)-75*430)
