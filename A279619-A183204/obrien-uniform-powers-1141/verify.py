"""A279619, O'Brien Conjecture 8.1. Exact rational and integer checks."""
from fractions import Fraction as F
from math import isqrt
if not __debug__: raise RuntimeError("assertions required")
S=10**100

def ataninv(d):
    x=sum(F((-1)**j,(2*j+1)*d**(2*j+1)) for j in range(96))
    return x,x+F(1,193*d**193)
a,b=ataninv(5)
c,d=ataninv(239)
pl=F(((16*a-4*d)*S)//1,S)
pu=F(((16*b-4*c)*S)//1+1,S)
s=isqrt(7*S*S)
xl=F((2*pl*S*S/(s+1))//1,S)
xu=F((2*pu*S*S/s)//1+1,S)
assert 0<xl<xu<3
def ex(x):
    total=t=F(1)
    for j in range(1,121):
        t=t*x/j
        total+=t
    return total,total+2*t*x/121
ql=(S/ex(xu)[1])//1
qu=(S/ex(xl)[0])//1+1
assert 0<ql<qu<S//10

# At max(|m|,|n|)=r there are 8r pairs, exponent at least r^2/2.
# For r>=16 use q^(r^2/2) <= 10^(-8r); successive bound ratio < 1/2.
assert 2*8*16*S<10**128
L=[S]
U=[S]
for j in range(900):
    L.append(L[-1]*ql//S)
    U.append((U[-1]*qu+S-1)//S)
powers=[m*m+m*n+2*n*n for m in range(-15,16) for n in range(-15,16)]
zl=F(sum(L[j] for j in powers),S)
zu=F(sum(U[j] for j in powers)+1,S)
digits="0955223052681267146513079107870296256727946666510071798669948234917659"
lo=F(int(digits),10**len(digits))
hi=lo+F(1,10**len(digits))
assert lo**2 < 27/(64*pu**3*zu**2) < 27/(64*pl**3*zl**2) < hi**2
print("Certified",len(digits),"decimal digits: 0."+digits+"...")

def binom(a,k):
    r=F(1)
    for i in range(k): r=r*(a-i)/(i+1)
    return r
def M(j,k):
    w=27*binom(F(1,2)-j,k)-({0:26,1:13,2:2}.get(k,0))
    return w-sum(x*binom(-F(3,2)-j,k-i)*(-1)**(k-i) for i,x in enumerate([27,-27,6]) if i<=k)/27
A=[F(1)]
for j in range(1,13):
    assert M(j,0)==0 and M(j,1)==-28*j
    A.append(sum(A[i]*M(i,j+1-i) for i in range(j))/(28*j))
assert A[1:4]==[F(-215,1008),F(-1265,290304),F(4683055,877879296)]
print("First five correction coefficients:",", ".join(map(str,A[1:6])))
u=[1,2]
for n in range(1,501):
    w,r=divmod((26*n*n+13*n+2)*u[-1]+3*(3*n-1)*(3*n-2)*u[-2],(n+1)**2)
    assert r==0
    u.append(w)
assert u[:18]==[1,2,22,336,6006,117348,2428272,52303680,1160427510,26337699740,608642155660,14272471122560,338764038330480,8123136091556640,196484811079765440,4788469475873867520,117465323079289162230,2898183118626011393100]
print("18 OEIS coefficients and exact recurrence through n=501 PASS")
