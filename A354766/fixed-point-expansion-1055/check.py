from fractions import Fraction as Q
from math import isqrt

N=200_000
spf=list(range(N+1))
for p in range(2,isqrt(N)+1):
    if spf[p]==p:
        for x in range(p*p,N+1,p):
            if spf[x]==x: spf[x]=p

T=[0]*(N+1)
T[1]=1
good=bytearray(N+1)
good[1]=1
for n in range(2,N+1):
    p=spf[n]
    m=n
    powp=1
    while m%p==0:
        m//=p
        powp*=p
    if p==2:
        t=2
    elif p==3:
        t=(3*powp-1)//2
    elif p%3==1:
        t=powp
    else:
        t=powp+2*(powp-1)//(p-1)
    T[n]=T[m]*t
    good[n]=(p%3==1 and good[n//p])

s=a=0
for n in range(1,N+1):
    s+=good[n]
    a+=T[n]==n
    assert (T[n]==n)==(good[n] or n%2==0 and good[n//2])
    if n in (10,100,1000,10000,100000,N):
        assert a==s+sum(good[:n//2+1])
        print(f'X={n}: semigroup={s}, fixed points={a}')

# Coefficient identity at each local prime: F_p(z)^2(1-z)(1-chi*z)
# equals 1 (p=1 mod3), 1-z^2 (p=2 mod3), 1-z (p=3).
def mul(a,b,k):
    c=[0]*(k+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:k+1-i]): c[i+j]+=x*y
    return c
k=16
for p in (2,3,7):
    chi=0 if p==3 else 1 if p%3==1 else -1
    f=[1]*(k+1) if chi==1 else [1]+[0]*k
    assert mul(mul(mul(f,f,k),[1,-1],k),[1,-chi],k)==(
        ([1] if chi==1 else [1,-1] if chi==0 else [1,0,-1])+[0]*(k-(0 if chi==1 else 1 if chi==0 else 2))
    )

# Rigorous leading-constant interval using a finite Euler product and a
# deliberately elementary tail bound. C^2=P/(2 sqrt(3)).
B=5000
P=Q(1)
for p in range(2,B+1):
    if spf[p]==p and p%3==2: P*=Q(p*p-1,p*p)
rlo,rhi=Q(17320508075,10**10),Q(17320508076,10**10)
assert rlo*rlo<3<rhi*rhi
lo,hi=P*(1-Q(1,B))/(2*rhi),P/(2*rlo)
a,b=Q(45178,100000),Q(45183,100000)
assert a*a<lo<hi<b*b
print('PASS exact local Euler factors and leading constant interval 0.45178 < C < 0.45183')
