"""Separate diagnostics. No imported routines from the proof code."""
import csv
from fractions import Fraction as F
from math import comb, prod, factorial, sqrt, erfc
from functools import cache

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")

# Store counts by last letter 1,2,3 without a 32, then 2,3 with a 32.
# Appending 1 after such a pattern is prohibited. This small-row check
# uses the direct automaton from beyond-omega/checks.py.
K = 47
assert 3**(3*K)<1<<256
A={(0,0):(1,0,0,0,0)}
empty=(0,)*5
rows={}
with open("full.txt") as data:
    for a in range(1,K+1):
        S={}
        for b in range(a+1):
            for c in range(b+1):
                x,y,z,e,f=A.get((b,c),empty)
                u=x+((y+z)<<256)
                x,y,z,e,f=S.get((b-1,c),empty)
                v,w=(x+y,0) if not c else (0,x+y+e+((z+f)<<256))
                x,y,z,e,f=S.get((b,c-1),empty)
                S[b,c]=u,v,x+y+z,w,e+f
        A=S
        value=sum(A[a,a])
        row=[]
        while value:
            row.append(value%(1<<256))
            value>>=256
        assert row==[int(x,16) for x in next(data).split()[2:]][::-1]
        rows[a]=row
print('Direct word counts, complete rows',K)


# Interpolate the small columns at nonconsecutive inputs by Lagrange.
def Q(k,j):
    if k in rows:
        return rows[k][j]
    assert 4<=j<=6
    knots=range(15,15+2*(2*j+2),2)
    out=sum(F(rows[h][j]*prod(k-i for i in knots if i!=h),
              prod(h-i for i in knots if i!=h)) for h in knots)
    assert out.denominator==1 and out>0
    return int(out)


def ratio(k,j):
    D=3*k//2-1
    return (F(Q(k,j)**2,Q(k,j-1)*Q(k,j+1)),
            F(comb(D,j)**2,comb(D,j+1)*comb(D,j-1)))


# Outward intervals for -log(1-y) with y=1-1/x.
def log_bounds(x):
    m=240
    u=10**32
    y=1-1/x
    a,b=y.numerator,y.denominator
    assert 0<a<b
    l=h=u
    L=H=0
    for i in range(1,m+1):
        l=l*a//b
        h=(h*a+b-1)//b
        L+=l//i
        H+=(h+i-1)//i
    return L,H+h*a//((m+1)*(b-a))+1


def value(r,b):
    l,h=log_bounds(r)
    a,c=log_bounds(b)
    lo,hi=10**15*l//c,10**15*h//a
    assert lo==hi
    return lo


with open('schedule.tsv') as t:
    entries=list(csv.DictReader(t,delimiter='\t'))
direct=interp=0
for x in entries:
    r,b=F(x['R_or_theta']),F(x['B_or_beta'])
    assert value(r,b)==int(x['exponent_truncated'].replace('.',''))
    if x['kind']=='point':
        k,j=int(x['k']),int(x['j'])
        assert (r,b)==ratio(k,j)
        direct+=k<=K
        interp+=k>K
assert len(entries)==694 and direct+interp==677
print('Point ratios direct',direct,'interpolated',interp,'independent logarithm bins',len(entries))
vals={k:value(*ratio(k,5)) for k in range(6,1040)}
assert all(vals[k+29]+1<vals[k] for k in range(6,602,2))
assert all(vals[k]+1<vals[k+29] and vals[k+29]+1<vals[k+2] for k in range(602,1012,2))
print('Even rows 6..600 precede the switch. Alternation checked at 602..1010.')
for k in (629,600,602,631,604,633):
    print(k,vals[k])
assert vals[629]<vals[600]<vals[602]<vals[631]<vals[604]<vals[633]


# Independent power-basis sign test. Signs of differences of products are
# invariant under a fixed positive rescaling of each Q_j. Use this to
# keep all Lagrange coefficients integral. The variable here is k-602.

def mul(*args):
    h=[1]
    for a in args:
        t=[0]*(len(h)+len(a)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(h):
                t[i+j]+=x*y
        h=t
    return h

def combine(terms):
    result=[]
    for c,a in terms:
        if len(result)<len(a):
            result.extend([0]*(len(a)-len(result)))
        for i,v in enumerate(a):
            result[i]+=c*v
    while result and not result[-1]:
        result.pop()
    return result

@cache
def col(j,d):
    q=2*j+1
    nodes=list(range(15,15+2*(q+1),2))
    t=combine((rows[h][j]*(-1)**(q-r)*comb(q,r),
               mul(*([602+d-g,1] for g in nodes if g!=h))) for r,h in enumerate(nodes))
    assert t[0]==factorial(q)*2**q*Q(602+d,j)
    return t

for d,m,e in [(2,1,F(1949455,10**6)),(27,2,F(1949591,10**6)),(29,3,F(1949455,10**6))]:
    X=mul(col(5,0),col(5,0),col(4,d),col(6,d))
    Y=mul(col(5,d),col(5,d),col(4,0),col(6,0))
    # B(k)/B(k+d)-1 = a/b with 4 times the original numerator and denominator.
    a=4*(3*d//2)
    b=mul([3*602-12,3],[3*602+2*(3*d//2)-10,3])
    P=combine((F(prod(e-i for i in range(l))*a**l,factorial(l)),mul(*([b]*(m-l))))
              for l in range(m+1))
    diff=combine([((-1)**m,mul(X,*([b]*m))),((-1)**(m+1),mul(Y,P))])
    assert len(diff)==43+2*m and all(x>0 for x in diff)
    print('Shift',d,'strictly positive power coefficients in k-602',len(diff))

# Numerical diagnostics only: compute positive moments of the exact
# hypergeometric differences, and test the new normal lower estimate.
def hyper(n,x,t):
    return [comb(x,i)*comb(n-x,t-i) if t-i>=0 else 0 for i in range(x+1)]


def cumulants(n,x,t):
    m=F(t*x,n)
    v=m*(1-F(x,n))*(n-t)/(n-1)
    return m,v,v*(n-2*x)*(n-2*t)/(n*(n-2))


cases=improved=0
for K in (430,580,1000):
    k=2*(K-1)//3
    for t in (142,K//2,K-118):
        for d in (0,1,2,4,7,13,22):
            x=k//2+d
            U,V=K+d,K-d
            a,b=hyper(U,x,t),hyper(V,x,t)
            m,v,c=cumulants(U,x,t)
            m2,v2,c2=cumulants(V,x,t)
            m,v,c=m-m2,v+v2,c-c2
            if v<25.25:
                continue
            s=f=0
            den=sum(a)*sum(b)
            for i,z in enumerate(a):
                if not z:continue
                for j,w in enumerate(b[:i]):
                    s+=(i-j)**2*z*w
                    f+=(i-j)*z*w
            assert m<=0
            V0=v-0.25
            arg=(-m+max(0,-c)/(2*v))/sqrt(v)
            err=0.08/V0+0.08*(abs(c)+0.25)/V0**1.5+1/(16*V0)
            new=v*(erfc(arg/sqrt(2))/2-err)+m*(f/den)
            assert new<s/den
            improved+=new>(sqrt(m*m+4*v)+m)*(f/den)/2
            cases+=1
print('Numerical Gaussian lower tests',cases,'improved over the square-root estimate',improved)
