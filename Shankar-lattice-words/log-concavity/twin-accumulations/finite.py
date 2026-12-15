"""Checkpoint 20. Based on second-accumulation/finite.py. Run with Python 3.10+."""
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


SCALE = 10**21

def logbounds(x):
    z = (x-1)/(x+1)
    assert 0<z<1
    unit = 10**42
    u=unit*z.numerator//z.denominator
    assert u+1<=unit//2
    a,b=u,u+1
    lo=hi=0
    for i in range(1,141,2):
        lo+=2*a//i
        hi+=(2*b+i-1)//i
        a=a*u*u//(unit*unit)
        b=(b*(u+1)**2+unit*unit-1)//(unit*unit)
    return lo,hi+b  # remaining series <= z^141 as z<=1/2


@cache
def floor(r,b):
    x,X=logbounds(r)
    y,Y=logbounds(b)
    n=SCALE*x//Y
    assert n*Y < SCALE*x and SCALE*X < (n+1)*y
    return n


def digits(n):
    return f'{n//SCALE}.{n%SCALE:021d}'


import csv
data=Path("prior.tsv").read_bytes()
assert sha256(data).hexdigest()=="5ad5d996988864fb7cf9c8225b5663882d080410713707222e5b07065de7122c"
prior=list(csv.DictReader(data.decode().splitlines(),delimiter="\t"))
assert len(prior)==694 and prior[-1]["stage"]=="omega*2+44"
points={(int(t["k"]),int(t["j"])) for t in prior if t["kind"]=="point"}
skipped=set(range(3,46,2)) | {int(t["r"]) for t in prior if t["kind"]=="offset"}
skippedj={int(t["j"]) for t in prior if t["kind"]=="column"}
assert skipped==set(range(3,64,2))|{10,12,14,16}
assert skippedj=={6,7,8,9}
def omit(k,j,r):
    return (r in skipped or j in skippedj or (k,j) in (initial|isolated) or
            (k,j) in points or r in (6,8) and k>=14 or j==5 and k>=602+29*(k%2))

def stream(k,j,r):
    return (j==4 and k>=44+5*(k%2)) or (r==4 and k>=34)

assert all(omit(k,5,3*k-12) for k in range(286,632))
assert not omit(44,4,122)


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
raw=Path("lower.txt").read_bytes()
assert sha256(raw).hexdigest()=="95210ba26814fc43279bf8fd6249e60ee413d815e50fbf8130e7a91f3ae58008"
low=[None]
for k,line in enumerate(raw.splitlines(),1):
    fields=line.split()
    assert int(fields[0])==k
    row=[int(x,16) for x in fields[1:]]
    assert len(row)==min(3*k//2,203) and min(row)>0
    if k<=285:
        assert full[k][1:][::-1][:len(row)]==row
    low.append(row)
assert len(low)==407
lower = [[0]+extend([row[j] if j<len(row) else 0 for row in low[1:]],
                     2*j+1,2000) for j in range(203)]
A = F(196565,100000)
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
        assert False
    a,b,_ = indices(k,j)
    return F(center**2,left*right),F(b,a)





# Entries indexed by type and parameter, before any individual deletions.
upper_limits = {r:limit(r) for r in (18,20,22,*range(65,84,2))}
lower_limits = {j:fixed(j) for j in (10,11,12,13,14)}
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


count = omitted = reserved = 0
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
        if stream(k,j,r):
            reserved+=1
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
assert count == omitted+reserved+sum(passed.values())+len(exceptions) == 60492
print('Rows through 285',count,'omitted',omitted,'streams',reserved,'passed',passed,'exceptions',len(exceptions))
print('Extra log passes',len(relaxed),relaxed)

# Polynomial tests in k at step two. Adjusted bands have zero leading term.
def certify(vals,adjusted):
    c = list(differences(vals))
    if adjusted:
        assert c.pop()==0
    assert min(c)>0
    return len(c)


count = extra = 0
for j in range(1,202):
    if j in (4,5,6,7,8,9):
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
    if r in skipped or r in (4,6,8):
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

@cache
def coeff(which,r):
    d=r if which=='upper' else 2*r+1
    vals=upper[r][:d+1] if which=='upper' else lower[r][1:d+2]
    return list(differences(vals))


def triple(which,k):
    if which=='upper':
        assert k>=10 and k%2==0
        def at(r):
            return sum(c*comb((k-r-4)//2,i) for i,c in enumerate(coeff('upper',r)))
        j=3*k//2-3
        return at(6),at(4),at(2),j
    assert which=='lower'
    def at(j):
        return sum(c*comb(k-1,i) for i,c in enumerate(coeff('lower',j)))
    return at(3),at(4),at(5),4


def candidate(which,k):
    l,c,r,j=triple(which,k)
    a,b,_=indices(k,j)
    return floor(F(c*c,l*r),F(b,a)), "point", k, j, F(c*c,l*r), F(b,a)


def comp(which,k,delta,s,e):
    l,c,r,j=triple(which,k)
    L,C,R,J=triple(which,k+delta)
    t,u=(j,J) if which=='upper' else (3*k//2-5, 3*(k+delta)//2-5)
    a,b=u-t,t*(u+1)
    assert 0<a<b
    w=[F(1)]
    for i in range(s):
        w.append(w[-1]*(e-i)/(i+1))
    d=lcm(*(z.denominator for z in w))
    P=sum(int(z*d)*a**i*b**(s-i) for i,z in enumerate(w))
    return (1 if s%2 else -1)*(P*C*C*l*r-d*b**s*c*c*L*R)


for which,delta,s,e in [('lower',2,1,19547),('lower',5,3,19547),
                         ('lower',3,2,19651),('upper',2,1,19546)]:
    cap=(36 if which=='lower' else 16)+2*s
    start=44 if which=='lower' else 34
    c=list(differences([comp(which,k,delta,s,F(e,10000))
                        for k in range(start,start+2*cap+1,2)]))
    print('Crossover proof',which,delta,s,e,'degree cap',cap,
          'positive',sum(x>0 for x in c),'negative',sum(x<0 for x in c),'zeros',c.count(0))
    assert c[-2:]==[0,0] and min(c[:-2])>0
    print('seed',candidate(which,start))
for which,r in [('lower',fixed(4)),('upper',limit(4))]:
    print('limit',which,r,digits(floor(*r)))
assert candidate("lower",44)[0]>F(19547,10000)*SCALE
assert candidate("upper",34)[0]>F(19546,10000)*SCALE
C=floor(*fixed(4))
U=floor(*limit(4))
assert C+1<F(19651,10000)*SCALE<U and U+1<A*SCALE
assert max(upper_limits)<122 and max(lower_limits)<48
assert all(not omit(k,4,3*k-10) for k in range(49,632))
assert all(not omit(k,3*k//2-3,4) for k in range(34,632,2))
assert all(k<=629 for k,j in points)
for k in range(1,286):
    for j in range(1,3*k//2-1):
        a,b,r=indices(k,j)
        if stream(k,j,r):
            assert not omit(k,j,r) and candidate('lower' if j==4 else 'upper',k)[4:]==ratio(k,j)


@cache
def col(i):
    assert i>=0
    return candidate('lower',44+i+4*(i%2))


@cache
def off(i):
    assert i>=0
    return candidate('upper',34+2*i)


def cut(fn,n):
    # First zero-based index whose value is strictly above the target.
    lo=-1
    hi=0
    while fn(hi)[0]<n:
        lo,hi=hi,2*hi+1
    while hi-lo>1:
        mid=(hi+lo)//2
        if fn(mid)[0]<n:
            lo=mid
        else:
            hi=mid
    assert n+1<fn(hi)[0] and (lo<0 or fn(lo)[0]+1<n)
    return hi


split=cut(off,C)
print('Offset split',split,'last before, first after',off(split-1),off(split))
groups=[[],[],[]]
for item in entries:
    n,kind,k,j,R,B=item
    if kind=='point':
        assert not stream(k,j,indices(k,j)[2])
        assert not omit(k,j,indices(k,j)[2])
        assert all(n+1<floor(*x) for x in (upper_limits.get(indices(k,j)[2]),lower_limits.get(j)) if x)
    assert n+1<A*SCALE and abs(n-C)>1 and abs(n-U)>1
    groups[(n>C)+(n>U)].append(item)
groups[0].extend(off(i) for i in range(split))
tsv=['stage\tkind\tk\tj\tr\texponent_truncated\tR_or_theta\tB_or_beta']
for g,group in enumerate(groups):
    base=(45,0,0)[g]
    streamfn=(col,lambda i:off(i+split),None)[g]
    group.sort()
    assert all(p[0]+1<q[0] for p,q in zip(group,group[1:]))
    ranks=[]
    for idx,item in enumerate(group):
        n,kind,k,j,R,B=item
        earlier=cut(streamfn,n) if streamfn else 0
        rank=idx+base+earlier
        assert not ranks or rank>ranks[-1]
        ranks.append(rank)
        stage='omega*'+str(g+2)+'+'+str(rank)
        if kind=='point':
            r=indices(k,j)[2]
        elif kind=='offset':
            r,j=j,0
        else:
            r=0
        tsv.append(f'{stage}\t{kind}\t{k or ""}\t{j or ""}\t{r or ""}\t{digits(n)}\t{R}\t{B}')
        if kind!='point' or idx<3 or idx>=len(group)-2 or g>0:
            print(stage,kind,k,j,r,digits(n))
    print('Block',g+2,'entries',len(group),'point/offset/column',
          *(sum(x[1]==kind for x in group) for kind in ('point','offset','column')))
    if streamfn:
        print('First stream value',streamfn(0))
        print('Next after last insert',ranks[-1]+1,streamfn(earlier))
        if earlier:
            print('Stream predecessor',streamfn(earlier-1))
        if g==0:
            assert ranks[0]>45
Path('schedule.tsv').write_text('\n'.join(tsv)+'\n')
