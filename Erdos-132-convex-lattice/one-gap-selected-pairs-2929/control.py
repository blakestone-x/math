"""Nonvacuous one-gap two-pair metric control; exact rational square-root brackets."""
from itertools import combinations
from fractions import Fraction as F
from math import factorial, isqrt

assert F(433,250)**2<3
assert F(1,169)+F(433,250)/13>F(10673,10000)**2-1
assert F(81,500)**2+F(433,250)*F(81,500)>F(1143,1000)**2-1
assert F(32,1000)<1/(26*F(1143,1000))
assert F(49,100)-F(49,100)**3/6>1/(2*F(10673,10000))
assert F(1572,1000)**13 * (2**23)<factorial(13)
def point(x):
    return F(x), F(x)
def add(a,b):
    return a[0]+b[0],a[1]+b[1]
def neg(a):
    return -a[1],-a[0]
def sub(a,b):
    return add(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b]
    return min(z),max(z)
def sq(a):
    if a[1]<0:return sq(neg(a))
    if a[0]<0:return F(0),max(a[0]**2,a[1]**2)
    return a[0]**2,a[1]**2
def root(a):
    assert a[0]>=0
    K=10**22
    def one(x):
        z=isqrt((x.numerator*K*K)//x.denominator)
        lo=F(z,K)
        return lo, lo if lo**2==x else lo+F(1,K)
    return one(a[0])[0],one(a[1])[1]
def cadd(a,b):
    return add(a[0],b[0]),add(a[1],b[1])
def csub(a,b):
    return sub(a[0],b[0]),sub(a[1],b[1])
def cscale(t,a):
    return mul(t,a[0]),mul(t,a[1])
def cmul(a,b):
    return sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))
def conj(a):
    return a[0],neg(a[1])
def norm(a):
    return add(sq(a[0]),sq(a[1]))
def meet(a,b):
    return max(a[0],b[0])<=min(a[1],b[1])


def recip(a):
    assert a[0]>0
    return 1/a[1],1/a[0]
D=point(F(11,10));one=point(1);zero=point(0)
s2=point(F(1,44));s=root(s2);c=root(sub(one,s2));u=(c,s)
q=sub(mul(D,c),root(sub(one,mul(sq(D),s2))))
rho=mul(D,recip(mul(point(2),c)))
lam=sub(one,mul(q,recip(rho)))
O=cscale(rho,conj(u))
Z=cscale(point(-1),cmul(u,u))
power=(one,zero); P=[]
for k in range(7):
    P.append(csub(O,cmul(O,power)))
    power=cmul(power,Z)
sels=(1,2,4,5)
P.extend(cadd(O,cscale(lam,csub(P[k],O))) for k in sels)
diam={(i,i+1) for i in range(6)}
unit={(i,i+3) for i in range(4)}|{(k+d,j+7) for j,k in enumerate(sels) for d in (-1,1)}
minimum={(k,j+7) for j,k in enumerate(sels)}
assert q[0]>F(1,13) and q[1]<F(81,500)
assert F(10673,10000)<D[0] and D[1]<F(1143,1000)
# The named diameters, units and minima follow analytically from the signs,
# the outer lag-three identity 1-4 sin(a)^2=1/D, and the inward definition.
assert sub(one,mul(point(4),s2))==recip(D)
pool=[]
for i,j in combinations(range(11),2):
    t=norm(csub(P[i],P[j])); pool.append(t)
    if (i,j) in diam: assert meet(t,sq(D))
    elif (i,j) in unit: assert meet(t,one)
    elif (i,j) in minimum: assert meet(t,sq(q))
    else: assert sq(q)[1]<t[0]<=t[1]<1, (i,j,t)
right=F(-1); count=0
for lo,hi in sorted(pool,key=lambda t:t[1]):
    if lo>right: count+=1; right=hi
assert count>=11
print("genuine original one-gap two-pair control; distinct squared labels at least",count)
