"""Checkpoint 19. Based on beyond-omega/finite.py. Run with Python 3.10+."""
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


@cache
def floor(r,b):
    x,X=logbounds(r)
    y,Y=logbounds(b)
    n=SCALE*x//Y
    assert n*Y < SCALE*x and SCALE*X < (n+1)*y
    return n


def digits(n):
    return f'{n//SCALE}.{n%SCALE:015d}'


skipped=set(range(3,46,2))
def omit(k,j,r):
    return (r in skipped or (k,j) in (initial|isolated) or r in (6,8) and k>=14)


def indices(k, j):
    D = 3*k//2-1
    r = 3*k-2*j-2
    assert 1 <= j < D and D-j == r//2 and r % 2 == k % 2
    return j*(D-j), (j+1)*(D-j+1), r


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

# Q_j(k), including zeros above the support, polynomial of degree <= 2j+1.
lower = [[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],
                     2*j+1,1450) for j in range(142)]
A = F(19545,10000)
MAX = 232
assert (A*SCALE).denominator == 1


@cache
def coefficient(j):
    d = 2*j+1
    lead = F(list(differences(lower[j][1:d+2]))[-1], factorial(d))
    assert lead>0
    return lead


def fixed(j):
    theta = coefficient(j)**2/(coefficient(j-1)*coefficient(j+1))
    return theta, F(j+1,j)


def ratio(k,j):
    if k <= 285:
        left,center,right = full[k][1:][::-1][j-1:j+2]
    else:
        assert j == 5
        left,center,right = (lower[g][k] for g in (4,5,6))
    a,b,_ = indices(k,j)
    return F(center**2,left*right),F(b,a)


def fifth(k):
    return floor(*ratio(k,5))


# Entries indexed by type and parameter, before any individual deletions.
upper_limits = {r:limit(r) for r in (10,12,14,16,47,49,51,53,55,57,59,61,63)}
lower_limits = {j:fixed(j) for j in (6,7,8,9)}
entries = [(floor(*x),'offset',0,r,*x) for r,x in upper_limits.items()]
entries += [(floor(*x),'column',0,j,*x) for j,x in lower_limits.items()]
assert max(t[0] for t in entries)+1<A*SCALE


def params(k,j):
    a,b,r = indices(k,j)
    options = []
    if r in upper_limits:
        theta,beta = upper_limits[r]
        options.append((floor(theta,beta),j,j+1,theta,'offset'))
    if j in lower_limits:
        theta,beta = lower_limits[j]
        options.append((floor(theta,beta),r//2,r//2+1,theta,'column'))
    if not options:
        return a,b,F(1),A,'ordinary',int(A*SCALE)
    n,i,l,theta,kind = min(options)
    return i,l,theta,F(n+1,SCALE),kind,n


def singleton(k,j):
    x = ratio(k,j)
    return floor(*x),'point',k,j,*x


count = omitted = 0
passed = dict(ordinary=0,offset=0,column=0)
exceptions,relaxed = [],[]
for k in range(1,286):
    row = full[k][1:][::-1]
    assert row[0]==1
    D = len(row)-1
    for j in range(1,D):
        a,b,r = indices(k,j)
        assert b*comb(D,j-1)*comb(D,j+1)==a*comb(D,j)**2
        count += 1
        if omit(k,j,r):
            omitted += 1
            continue
        i,l,theta,e,kind,n = params(k,j)
        if polynomial(i,l,theta,e,*row[j-1:j+2],m=4)<=0:
            item = singleton(k,j)
            if item[0]+1<n:
                entries.append(item)
                exceptions.append((k,j))
                continue
            assert n+1<item[0]
            relaxed.append((k,j))
        passed[kind] += 1
assert count == omitted+sum(passed.values())+len(exceptions) == 60492
print('Rows through 285',count,'omitted',omitted,'passed',passed,'exceptions',len(exceptions))
print('Extra log passes',len(relaxed),relaxed)

# Every remaining comparison before the two parity tails in column five.
before_tail = [k for k in range(286,630) if k<602 or k%2]
assert len(before_tail) == 330
entries.extend(singleton(k,5) for k in before_tail)
print('Additional individual comparisons in column five',len(before_tail))

# A sign test for the quotient of two ratios. Clear all denominators.
def comparison(k,offset,m,E):
    i = k+offset
    T,U = 3*k//2-6, 3*i//2-6
    a,b = U-T,T*(U+1)
    assert 0<a<b
    X = lower[5][k]**2*lower[4][i]*lower[6][i]
    Y = lower[5][i]**2*lower[4][k]*lower[6][k]
    w = [F(1)]
    for l in range(m):
        w.append(w[-1]*(E-l)/(l+1))
    D = lcm(*(x.denominator for x in w))
    P = sum(int(D*x)*a**l*b**(m-l) for l,x in enumerate(w))
    return (1 if m%2 else -1)*(P*Y-D*b**m*X)


Emin = F(1949455,10**6)
Emax = F(19496,10**4)
R5,B5 = fixed(5)
assert R5 == F(5226826488,3663254375) and B5 == F(6,5)
L5 = floor(R5,B5)
assert Emin*SCALE < fifth(602) < L5 < L5+1 < Emax*SCALE
print('Fixed j=5',R5,B5,digits(L5))
for offset,m,E in ((2,1,Emin),(29,3,Emin),(27,2,Emax)):
    degree = 44+2*m
    vals = [comparison(k,offset,m,E) for k in range(602,602+2*(degree+1),2)]
    coef = list(differences(vals))
    assert min(coef[:-2])>0 and coef[-2:]==[0,0]
    print('Parity shift',offset,'degree cap',degree,'positive',len(coef)-2,
          'then two zeros, constant coefficient',coef[0])
gaps = [(fifth(k)-fifth(k+29),k) for k in range(6,602,2)]
assert min(gaps)==(189077,600)
print('Every even k=6..600 has e(k+29,5)<e(k,5), tests',len(gaps))
for k in (598,600,602,604):
    print('k',k,'k+29 minus k, strict bounds in 1e-15',
          fifth(k+29)-fifth(k)-1,fifth(k+29)-fifth(k)+1)
assert fifth(629)+1 < fifth(600) < fifth(600)+1 < fifth(602) < fifth(602)+1 < fifth(631)
assert fifth(631)+1 < fifth(604)


def contains(entry,k,j):
    n,kind,h,g,R,B = entry
    if kind=='point':
        return (k,j)==(h,g)
    if kind=='column':
        return j==g
    assert kind=='offset'
    return 3*k-2*j-2==g


entries.sort()
assert all(x[0]+1<y[0] for x,y in zip(entries,entries[1:]))
pre = [item for item in entries if item[0]<L5]
post = entries[len(pre):]
assert len(pre)==649 and pre[-1][2:4]==(600,5) and pre[41][1:4]==('offset',0,53)
assert pre[-1][0]+1 < fifth(602) and L5+1 < post[0][0]
assert len(post)==45 and post[0][2:4]==(24,33) and post[-1][0]+1<A*SCALE
assert max(upper_limits)<3*286-12 and 5 not in lower_limits
table = ['stage\tkind\tk\tj\tr\texponent_truncated\tR_or_theta\tB_or_beta']
for i,item in enumerate(entries):
    n,kind,k,j,R,B = item
    stage = 'omega+'+str(i+1) if i<len(pre) else 'omega*2+'+str(i-len(pre))
    if kind=='point':
        assert not any(contains(x,k,j) for x in entries[:i])
        r = 3*k-2*j-2
    elif kind=='offset':
        r,j = j,0
    else:
        r = 0
    assert floor(R,B)==n
    table.append(f'{stage}\t{kind}\t{k or ""}\t{j or ""}\t{r or ""}\t{digits(n)}\t{R}\t{B}')
    if kind!='point' or i>=len(pre)-2:
        print('Stage',stage,kind,k or '-',j or '-',r or '-',digits(n))
Path('schedule.tsv').write_text('\n'.join(table)+'\n')
for group in (pre[:41],pre[41:],post):
    print('Entries',len(group),'points, offsets, columns',
          *(sum(t[1]==kind for t in group) for kind in ('point','offset','column')))

# Polynomial tests in k at step two. Adjusted bands have zero leading term.
def certify(vals,adjusted):
    c = list(differences(vals))
    if adjusted:
        assert c.pop()==0
    assert min(c)>0
    return len(c)


count = extra = 0
for j in range(1,141):
    if j==5:
        continue
    for start in (286,287):
        vals=[]
        for k in range(start,start+2*(4*j+5),2):
            a,b,theta,e,kind,n=params(k,j)
            assert kind == ('column' if j in lower_limits else 'ordinary')
            vals.append(polynomial(a,b,theta,e,lower[j-1][k],lower[j][k],lower[j+1][k]))
        if j in lower_limits:
            extra+=certify(vals,True)
        else:
            count+=certify(vals,False)
print('Lower Newton positives ordinary',count,'adjusted',extra,'zeros',2*len(lower_limits))

# Upper edge Q at offset r and row k=r+4+2i.  The neighboring
# offsets use i-1 (r+2) and i+1 (r-2) at the same k.
wide = load('wider.txt', '8ed4cdcf4b72bee451463dc359335f0f05e70ee3571b74a6decd12aaa547d68a', 706, 120)
for k in range(1,286):
    assert full[k][:len(wide[k])]==wide[k]
print('All 285 complete rows overlap correctly.')
upper = [extend([wide[k][r//2+1] for k in range(r+4,len(wide),2)],r,600)
         for r in range(MAX+3)]
for r in sorted({r+d for r in upper_limits for d in (-2,0,2)}):
    value=list(differences(upper[r][:r+1]))[-1]
    assert value==lead(r)*2**r*factorial(r)
count = extra = 0
for r in range(2,MAX+1):
    if r in skipped or r in (6,8):
        continue
    start = (286+r%2-r-4)//2
    vals=[]
    degree=2*r+4
    for i in range(start,start+degree+1):
        k = r+4+2*i
        j = (3*k-r-2)//2
        assert r==3*k-2*j-2
        a,b,theta,e,kind,n=params(k,j)
        assert kind == ('offset' if r in upper_limits else 'ordinary')
        vals.append(polynomial(a,b,theta,e,upper[r+2][i-1],upper[r][i],upper[r-2][i+1],4))
    if r in upper_limits:
        extra+=certify(vals,True)
    else:
        count+=certify(vals,False)
print('Upper Newton positives ordinary',count,'adjusted',extra,'zeros',len(upper_limits))

assert not omit(44,4,3*44-10) and not any(contains(item,44,4) for item in entries)
R,B=ratio(44,4)
assert floor(R,B)>A*SCALE
print('Next upper bound only, (44,4)',R,B,digits(floor(R,B)))
