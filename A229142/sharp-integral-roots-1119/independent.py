"""Independent literal word and exact valuation checks for the colored extension."""
from functools import cache
from itertools import product
from math import comb, factorial, gcd, lcm
from fractions import Fraction
@cache
def F(n):return factorial(n)
def multinomial(C):
    return F(sum(C))//prod(F(x) for x in C)
def prod(a):
    x=1
    for v in a:x*=v
    return x
@cache
def P(r,k,m):
    g=gcd(k,*m)
    return multinomial((k,)*r+m)-sum(P(r,k//d,tuple(x//d for x in m)) for d in range(2,g+1) if g%d==0)
def words(C):
    if not any(C):yield ();return
    for i,x in enumerate(C):
        if x:
            for tail in words(C[:i]+(x-1,)+C[i+1:]):
                yield (i,)+tail
def is_primitive(w):
    return not any(w==w[:d]*(len(w)//d) for d in range(1,len(w)) if len(w)%d==0)
literalwords=literalcases=colored=0
for r in range(2,12):
    H=F(r-1)
    for g in range(1,5):
        for k in range(1,9):
            for m in product(range(5),repeat=g):
                n=k+sum(m); L=n+(r-1)*k; v=P(r,k,m)
                assert v>=0 and v%(H*lcm(n,L))==0
                colored+=1
                if L<=8:
                    a=b=0
                    for w in words((k,)*r+m):
                        a+=1
                        b+=is_primitive(w)
                    assert a==multinomial((k,)*r+m) and b==v
                    literalwords+=a;literalcases+=1
print('PASS colored primitive divisibility',colored,'literal cases',literalcases,'literal words',literalwords)
def prime(p):
    return all(p%i for i in range(2,1+int(p**.5)))
def val(a,p):
    u=0
    while a%p==0:a//=p;u+=1
    return u
s=0
for r in range(2,121):
    H=F(r-1)
    for p in range(2,r+1):
        if not prime(p) or r%p:continue
        q=p**val(r,p)
        e=sum(P(r,j,(q-j,)) for j in range(1,q+1))//q
        assert e%H==0 and e//H%p!=0
        X=[multinomial((j,)*r+(q-j,)) for j in range(1,q+1) if j%p]
        assert X[0]//F(r)%p==1
        assert all(v%(p*F(r))==0 for v in X[1:])
        s+=1
print('PASS independent maximum-root prime certificates r<=120:',s)
t=0
for r in range(2,121):
    K=F(r-2)
    for p in range(2,r+1):
        if not prime(p) or r*(r-1)%p: continue
        q=p**val(r*(r-1),p)
        exps=0
        for j in range(1,q):
            L=q+(r-1)*j
            D,R=divmod((q-j)*P(r,j,(q-j,)),q*L)
            assert R==0 and D%K==0
            exps+=D
        assert exps%K==0 and exps//K%p!=0
        t+=1
print('PASS independent shifted maximum-root prime certificates r<=120:',t)
