"""Exact normalized-angle interval exclusion for the three rank-five rows."""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial
from collections import Counter

P=Q(314159265358979323846,10**20)
eps=Q(1,10**20)
def atan(n):
    terms=[(-1)**j*Q(1,(2*j+1)*n**(2*j+1)) for j in range(36)]
    return sum(terms),sum(terms[:-1])
al,ah=atan(5)
bl,bh=atan(239)
assert P<16*al-4*bh<16*ah-4*bl<P+eps

ZERO=Q(0); ONE=Q(1); A=Q(1,5); H=Q(1,3)
r=Q(4)**41/factorial(41)+eps
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def sub(x,y):return add(x,neg(y))
def cv(k):return Q(k),Q(k)

@lru_cache(None)
def trig(x,sine):
    """Rational Taylor enclosure for sin(pi*x) or cos(pi*x), 0<=x<=1."""
    assert 0<=x<=1
    y=P*x
    p=y if sine else ONE
    s=p
    for k in range(2+int(sine),41,2):
        p*=-(y*y)/(k*(k-1))
        s+=p
    return s-r,s+r

def full_cos(x):return trig(x[1],False)[0],trig(x[0],False)[1]
def full_sin(x):
    a,b=trig(x[0],True),trig(x[1],True)
    return min(a[0],b[0]),ONE if x[0]<=Q(1,2)<=x[1] else max(a[1],b[1])

@lru_cache(None)
def f0(a,b):
    I=add(add(cv(3),neg(add(trig(a,False),trig(a,False)))),neg(add(trig(b,False),trig(b,False))))
    J=trig(a+b,False)
    return add(I,add(J,J))
def F(a,b):
    assert 0<=a[0]<=a[1]<=H and 0<=b[0]<=b[1]<=H
    return f0(a[1],b[1])[0],f0(a[0],b[0])[1]
def S(a):
    P0=full_cos(a)
    return neg(add(sub(P0,cv(1)),sub(P0,cv(1))))

def root(h,cap,depth=14):
    """Enclose every root of any one of the decreasing functions covered by h."""
    if h(ZERO)[1]<0 or h(cap)[0]>0:return None
    def bisection(lower):
        a,b=ZERO,cap
        for _ in range(depth):
            m=(a+b)/2; z=h(m)
            if (z[0]>0 if lower else z[1]>=0):a=m
            else:b=m
        return a if lower else b
    J=bisection(True),bisection(False)
    return J if J[0]<=J[1] else None

def bound(M,mode):
    T=S(M)
    a1=root(lambda x:sub(F(cv(x),M),T),A)
    a2=root(lambda x:sub(F(cv(x),cv(A)),T),A)
    if mode==0:
        K=F(cv(A),M)
        a4=root(lambda x:sub(K,S(cv(x))),A)
    if mode==1:
        a4=root(lambda x:sub(F(cv(x),M),S(cv(x))),A)
    if mode==2:
        K=S(cv(A))
        a4=root(lambda x:sub(F(cv(x),M),K),A)
    if None in (a1,a2,a4):return 'no root'
    a3=sub(cv(1-2*A),add(add(M,a1),add(a2,a4)))
    a3=max(a3[0],ZERO),min(a3[1],A)
    if a3[0]>a3[1] or any(i[0]>=j[1] for i,j in zip((a1,a2,a3,a4),(a2,a3,a4,cv(A)))):
        return 'order'
    Z=sub(F(a3,a4),T)
    if Z[0]>0 or Z[1]<0:return 'third-step level'
    coord=(a1,a2,a3,a4,cv(A),M)
    word=(0,3,2,1,4,4,5) if mode==0 else (0,4,4,1,2,3,5)
    P=real=imag=cv(0)
    for j,i in enumerate(word):
        B=max(ZERO,P[0]),min(ONE,P[1])
        if B[0]>B[1]:return 'phase range'
        c,s=full_cos(B),full_sin(B)
        real=add(real,c if j%2==0 else neg(c))
        imag=add(imag,neg(s) if j%2==0 else s)
        P=add(P,coord[i])
    if real[0]>0 or real[1]<0 or imag[0]>0 or imag[1]<0:return 'unit-vector closure'
    return None

for mode in range(3):
    stack=[(A,H,0)];N=Counter();D=0
    while stack:
        a,b,d=stack.pop()
        D=max(D,d)
        kind=bound((a,b),mode)
        if kind is not None:
            N[kind]+=1
            continue
        assert d<20,(mode,a,b)
        m=(a+b)/2
        stack.extend(((m,b,d+1),(a,m,d+1)))
    print('mode',mode,'leaves',sum(N.values()),'max depth',D,sorted(N.items()),flush=True)
