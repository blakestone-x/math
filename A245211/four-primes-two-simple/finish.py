"""Exact completions of a partly specified weighted divisor sum.

Ratios A/E are in lowest terms. The routines may retain composite bases,
but never discard a possible prime completion.
"""
from heads import H,modulo,P
from functools import cache
from math import gcd,isqrt
from collections import Counter
stats=Counter()

def ratio(a,b):
 h=gcd(a,b)
 return a//h,b//h

def root(v,n):
 assert v>=1 and n>=1
 if n==1:return v
 if n==2:return isqrt(v)
 # First k with k^n > v, minus one.
 a=1;b=1<<((v.bit_length()+n-1)//n)
 while a+1<b:
    m=(a+b)//2
    if m**n<=v:a=m
    else:b=m
 return a

def powers(u,n,x):
 # All t > x, 1 <= v <= n with t^v=u.
 if u>x:yield u,1
 for v in range(2,n+1):
    if (x+1)**v>u:return
    if v%2==0 and u%8!=1:continue  # u is odd
    if any(pow(u,(p-1)//gcd(p-1,v),p)!=1 for p in (3,5,7,11,13,17,19,23,29,31) if u%p):
        continue
    t=root(u,v)
    if t**v==u:yield t,v

def last(A,E,j,x):
 # F_j(t) has exact denominator t^j.
 t=root(E,j)
 if t>x and t**j==E and H(j,t)==A:
    yield t

def simple(A,E,x):
 # Both final primes are simple.
 stats['two simple']+=1
 g=A-4*E
 if g<=0 or E<=x:return
 if g>2 and (2*E+1)%(g-2)==0:
    q=(2*E+1)//(g-2)
    if q>x:yield E,q
 if g%2 and E>x*x:
    s=(g-1)//2
    d=s*s-4*E
    if d>=0 and d%16 in (0,1,4,9):
        v=isqrt(d)
        if v*v==d and (s-v)%2==0 and (s-v)//2>x:
            yield (s-v)//2,(s+v)//2

@cache
def labels(p):
 out=[]
 for t in range(1,p):
    d=[0]*p
    for v in range(1,82):
        d[pow(t,v,p)]|=1<<v
    out.append(d)
 return out

@cache
def f_inv(p,j):
 return [pow(modulo(j,t,p),p-2,p) for t in range(1,p)]

def local(A,E,j,x):
 # The mixed case E=t^v q. Test roots with unit t modulo l <= x.
 assert j<=81
 mask=(1<<(j+1))-2
 for p in P:
    if p>251 or p>x:break
    r=E%p
    if r==0:return 0
    a=A%p
    if a==0:continue
    m=0
    for inv,table in zip(f_inv(p,j),labels(p)):
        if inv:m|=table[(a*inv-2*r)%p]
    mask&=m
    if not mask:return 0
 return mask

def mixed(A,E,j,x):
 stats['mixed']+=1
 if E<=x or A<=2*(j+1)*E:return
 # E=q
 for t in last(*ratio(A,E*2+1),j,x):
    yield t,E
 # E=t^v
 for t,v in powers(E,j,x):
    h=H(j,t)
    b=A*t**(j-v)-2*h
    if b>0 and h%b==0 and h//b>x:yield t,h//b
 # E=t^v q
 if E<=x*x:return
 good=local(A,E,j,x)
 if good:raise ArithmeticError("Unresolved mixed denominator",A,E,j,x,good)
