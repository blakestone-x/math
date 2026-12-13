"""Checkpoint 18. Finite, log interval and Newton certificates. Run with Python 3.10+."""
from fractions import Fraction as F
from functools import cache
from math import comb, factorial, lcm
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



initial = {(2,1),(4,2),(6,2),(4,3),(6,3),(4,1),(8,3),(8,9),
           (10,11),(10,12),(12,14),(12,13)}
isolated = {(10,3),(12,15),(8,2),(14,15),(8,4),(16,18),(10,4),(14,18),
            (12,3),(18,21),(16,17),(20,24),(12,4)}

def differences(values):
    while values:
        yield values[0]
        values = [y-x for x,y in zip(values,values[1:])]


# Alternative vacancy computation of all leading coefficients.
@cache
def lead(r):
    n = r+2
    w = [sum((l-2*a)*comb(l,a) for a in range((l+1)//2)) for l in range(n+1)]
    total = sum(comb(n,l)*comb(n-l,m)*w[l]*w[m]*2**(n-l-m)
                for l in range(n+1) for m in range(n-l+1))
    return F(total,2**r*factorial(n))


@cache
def limit(r):
    return lead(r)**2/(lead(r-2)*lead(r+2)),F(r//2+1,r//2)


SCALE = 10**15

def logbounds(x):
    z = (x-1)/(x+1)
    assert 0<z<1
    n,d = z.numerator,z.denominator
    # Outward rounding in fixed units at each term and at the remainder.
    unit = 10**28
    lo = sum((2*unit*n**i)//(i*d**i) for i in range(1,101,2))
    err = (2*unit*n**101)//(101*d**99*(d*d-n*n)) + 1
    return lo,lo+50+err


def floor(r,b):
    x,X=logbounds(r)
    y,Y=logbounds(b)
    n=SCALE*x//Y
    assert n*Y < SCALE*x and SCALE*X < (n+1)*y
    return n


def digits(n):
    return f'{n//SCALE}.{n%SCALE:015d}'


A = F(973,500)
skipped=set(range(3,46,2))
def omit(k,j,r):
    return (r in skipped or (k,j) in (initial|isolated) or r in (6,8) and k>=14)


adjust={r:limit(r) for r in (10,12,47,49,51)}
@cache
def adjusted(r):
    return F(floor(*adjust[r])+1,SCALE)


for r in adjust:
    assert adjusted(r)<A
    print('Adjusting',r,digits(floor(*adjust[r])))


def indices(k, j):
    D = 3*k//2-1
    r = 3*k-2*j-2
    assert 1 <= j < D and D-j == r//2 and r % 2 == k % 2
    return j*(D-j), (j+1)*(D-j+1), r


def parameters(k,j):
    a,b,r=indices(k,j)
    assert r not in skipped
    if r in adjust:
        assert j*(r//2)==a and (j+1)*(1+r//2)==b
        return j,j+1,limit(r)[0], adjusted(r)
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
for r in sorted({r+d for r in adjust for d in (-2,0,2)}):
    value=list(differences(upper[r][:r+1]))[-1]
    assert value==lead(r)*2**r*factorial(r)
entries=[(floor(*limit(r)),r,0,0) for r in adjust]
count = omitted = ordinary = adjusted_count = 0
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
        if omit(k,j,r):
            omitted+=1
            continue
        c,d,theta,e=parameters(k,j)
        left,center,right=row[j-1:j+2]
        if polynomial(c,d,theta,e,left,center,right,m=4)<=0:
            relaxed.append((k,j))
            R,B=F(center**2,left*right),F(b,a)
            value=floor(R,B)
            cutoff=floor(*adjust[r]) if r in adjust else A*SCALE
            if value+1<cutoff:
                exceptions.append((k,j))
                entries.append((value,r,k,j))
                continue
            assert value > cutoff+1
        if r in adjust:adjusted_count+=1
        else:ordinary+=1
assert count==omitted+ordinary+adjusted_count+len(exceptions)==60492
assert len(relaxed)==len(exceptions)==36
print('Rows through 285, total',count,'omitted',omitted,'ordinary',ordinary,
      'adjusted',adjusted_count,'exceptions',len(exceptions))
print('Binomial tests at (19,4), Q3..Q5',full[19][1:][::-1][3:6])
entries.sort()
assert len(entries)==41 and entries[0][2:]==(19,4)
assert all(x[0]+1<y[0] for x,y in zip(entries,entries[1:]))
assert entries[-1][0]+1<A*SCALE
table=['after_omega\tr\tk\tj\texponent_truncated\tR_or_theta\tB_or_beta']
for i,(v,r,k,j) in enumerate(entries,1):
    if k:
        row=full[k][1:][::-1]
        a,b,r0=indices(k,j)
        assert r0==r
        R,B=F(row[j]**2,row[j-1]*row[j+1]),F(b,a)
        if i==1:assert (R,B)==(F(348520656050,208247892669),F(30,23))
    else:
        R,B=limit(r)
        removes=[(h,g) for y,t,h,g in entries if h and t==r]
        assert all(y+1<v for y,t,h,g in entries if h and t==r)
        print('Band',i,'r',r,'earlier new omissions',removes)
    assert v==floor(R,B)
    table.append(f'{i}\t{r}\t{k or ""}\t{j or ""}\t{digits(v)}\t{R}\t{B}')
Path('schedule.tsv').write_text('\n'.join(table)+'\n')
print('Strictly separated ranks',len(entries),'first',digits(entries[0][0]),
      'last',digits(entries[-1][0]))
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
    if r in adjust:
        assert list(differences(values))[-1] == 0
        n=positive(values[:-1])
        print('Offset',r,'positive coefficients',n,'then leading zero')
        extra+=n
    else:
        count+=positive(values)
print('Upper Newton coefficients, ordinary',count,'adjusted',extra)



# Upper bounds only after the 41 stages.
assert floor(*limit(53))>A*SCALE
print('Next band upper bound r=53',digits(floor(*limit(53))))
for j in (5,6):
    d={i:list(differences(lower[i][1:2*i+3]))[-1]/F(factorial(2*i+1))
       for i in range(j-1,j+2)}
    assert min(d.values())>0
    R=d[j]**2/(d[j-1]*d[j+1])
    print('Fixed j limit',j,R,F(j+1,j),digits(floor(R,F(j+1,j))))
