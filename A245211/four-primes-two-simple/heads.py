"""Finite first-prime problem for the two-simple-factor case."""
from bisect import bisect_right
from functools import cache
from math import gcd,isqrt,prod
from itertools import product

def primes(B):
 p=bytearray(b'\x01')*(B+1)
 p[0]=p[1]=0
 for i in range(2,isqrt(B)+1):
    if p[i]:
        p[i*i::i]=bytes((B-i*i)//i+1)
 return [i for i in range(B+1) if p[i]]

def H(i,x):
 return (((i+1)*x-(i+2))*x**(i+1)+1)//(x-1)**2

def modulo(e,r,p):
 x=pow(r,-1,p)
 m=0
 for i in range(1,e+2):m=(m*x+i)%p
 return m

def profiles():
 for a in range(4,114):
    if a%4>1:continue
    for b in range(4,min(55,a)+1):
        if b%4>1:continue
        D=4*(a+1)*(b+1)
        C=D+1
        if (4*a*(b+1)+1)**(a+2)>=(4*C)**72:continue
        if (4*b*(a+1)+1)**(b+2)>=(4*C)**36:continue
        if not any((modulo(a,x,3)*modulo(b,y,3)*modulo(1,p,3)*modulo(1,q,3)-C)%3==0
                   for x,y,p,q in product([1,2],repeat=4)):continue
        yield a,b

shapes=tuple(profiles())
P=primes(8*max(4*(a+1)*(b+1)+1 for a,b in shapes)+1)
SP=set(P)
blocks=[(P[k],P[k+95],prod(P[k:k+96])) for k in range(0,len(P)-95,96)]

@cache
def possible(i,x):
 h=H(i,x)
 v=1
 for p,q,G in blocks:
    if p>=x:break
    f=gcd(G,h)
    if f==1: continue
    if q>=x:
        f=prod(t for t in P[bisect_right(P,p-1):bisect_right(P,x)] if f%t==0)
    while f>1:
        v*=f
        if v>maxC:return 0
        h//=f
        f=gcd(f,h)
 return v

maxC=max(4*(a+1)*(b+1)+1 for a,b in shapes)
def cases(counts):
 assert blocks[-1][1]>4*maxC
 for a,b in shapes:
    D=4*(a+1)*(b+1)
    C=D+1
    for i,j in sorted(set([(a,b),(b,a)])):
        for x in P:
            if x<=D*i//(i+1):continue
            if x>4*C:break
            counts['x']+=1
            v=possible(i,x)
            if not v or C%v:continue
            counts['small']+=1
            h=H(i,x)
            den=x**i
            g=C*den-D//(i+1)*h
            if g<=0:continue
            bound=(2*C*den-1)//g
            if bound<=x:continue
            counts['size']+=1
            # The other repeated prime t satisfies t > (C/gap-1)*j/(j+1).
            lo=max(x+1,((C*den-g)*j)//((j+1)*g)+1)
            # First tail x or t. Even if both simple heads have appeared,
            # the first event of this kind is < (4*C*x^2*t^2)^4.
            # If x comes first, max first-tail bound after the head x.
            if j>=6 and x**(i+2)>=(4*C*x*x)**12 and lo**(j-6)>=(4*C*x*x)**4:
                continue
            if j>6:
                power=j-6
                # Including t^2 in Q even if t has not opened yet is safe.
                Q=4*C*x*x
                def possible_order(l):
                    # l simple heads before x tail, capped at two.
                    k=4>>l
                    upper=Q**4*x**((i-2)*k)
                    if lo**power>=upper:return False
                    if l<2:
                        # x^(i+2) < (Q t^2)^(2^l).
                        if x**((i+2)*power)>=(Q**power*upper**2)**(1<<l):return False
                    return True
                if not any(possible_order(l)for l in range(3)):continue
            counts['final']+=1
            yield i,j,x,2*bound+1
