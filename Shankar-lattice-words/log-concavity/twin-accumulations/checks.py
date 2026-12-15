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
K = 53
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



# Extrapolate the three neighbors from independent, spaced rows.
@cache
def q(k,j):
    if k in rows:
        return rows[k][j]
    if j<=5:
        assert 3<=j<=5
        d=2*j+1
        knots=list(range(9,9+3*(d+1),3))
        get=lambda h:rows[h][j]
    else:
        d=3*k-2*j-2
        assert d in (2,4,6) and k%2==0
        knots=list(range(12,12+6*(d+1),6))
        get=lambda h:rows[h][(3*h-d-2)//2]
    z=sum(F(get(h)*prod(k-i for i in knots if i!=h),prod(h-i for i in knots if i!=h))
          for h in knots)
    assert z.denominator==1
    return int(z)


def ratio(k,j):
    D=3*k//2-1
    return F(q(k,j)**2,q(k,j-1)*q(k,j+1)),F((j+1)*(D-j+1),j*(D-j))

# Outward intervals for -log(1-y) with y=1-1/x.
def log_bounds(x):
    m=240
    u=10**37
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
    lo,hi=10**21*l//c,10**21*h//a
    assert lo==hi
    return lo


with open('schedule.tsv') as t:
    entries=list(csv.DictReader(t,delimiter='\t'))

@cache
def stream(block,n):
    assert n>=0
    if block==2:
        k=44+2*(n//2)+5*(n%2)
        return value(*ratio(k,4))
    assert block==3
    return value(*ratio(1430+2*n,2142+3*n))

direct=interp=brackets=0
seen={2:0,3:0,4:0}
last=-1
for x in entries:
    r,b=F(x['R_or_theta']),F(x['B_or_beta'])
    z=value(r,b)
    assert z==int(x['exponent_truncated'].replace('.','')) and z>last+1
    last=z
    if x['kind']=='point':
        k,j=int(x['k']),int(x['j'])
        assert (r,b)==ratio(k,j)
        direct+=k<=K
        interp+=k>K
    block,rank=map(int,x["stage"][6:].split("+"))
    n=rank-(45 if block==2 else 0)-seen[block]
    if block<=3:
        assert n>0 and stream(block,n-1)+1<z<stream(block,n)-1
        brackets+=1
    else:
        assert n==0
    seen[block]+=1
assert seen=={2:761,3:4,4:5}
print("Table entries",len(entries),"point checks direct",direct,"extrapolated",interp)
print("Log bins and neighboring stream brackets",len(entries),brackets)
print("Column values near the last insertion",stream(2,1984648),stream(2,1984649))
print("Next candidate (51,32)",*ratio(51,32),value(*ratio(51,32)))
assert value(*ratio(51,32))>196565*10**16
# Wallis bounds on the conditional mean and squared zero probability.
for m in range(500):
    z=F(comb(m,m//2),2**m)
    L=(m+(m%2))*z if not m%2 else F(m*comb(m-1,m//2),2**(m-1))
    # L=E|S_m|. A direct sum is used for a smaller sample.
    if m<=100:
        assert L==F(sum(abs(m-2*i)*comb(m,i) for i in range(m+1)),2**m)
    if m>=7 and m%2==0:assert z*z<=F(1,10)
    if m>=2:
        assert F(2*(m-1)*113,355)<L*L<F(2*(m+1)*106,333)
print("Random walk checks",500)
# Independent rational upper bounds on both Fourier constants. e^x >= Taylor.
g=F(11,24)
def expup(x):
    return 1/sum(x**i/factorial(i) for i in range(50))
pi=F(333,106)
assert F(131,100)**2>F(355,113)/(4*g)
I4=F(131,100)*3/(4*g*g)
I3=1/(2*g*g)
c=(F(16,216)*I4+2*25**2*expup(25*g)+expup(F(25,2)))/pi
b=I3/(6*pi)
assert c<F(12,100) and b<F(13,100)
print('Fourier constants below',float(c),float(b))
