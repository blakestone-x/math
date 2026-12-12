#!/usr/bin/env python3
"""Exact local obstructions for Sun's Franel indices 2**t+3, t=11,...,120."""
from functools import lru_cache
from math import comb, isqrt

def prime(p):
    return p > 1 and all(p % q for q in range(2,isqrt(p)+1))

def digits(n,p):
    while n:
        n,d=divmod(n,p)
        yield d

def small_row(d,p):
    return [comb(d,j)**2*comb(2*d-2*j,d)%p for j in range(d//2+1)]

def eval_poly(c,x,p):
    y=0
    for z in reversed(c):
        y=(x*y+z)%p
    return y

def vp_fact(n,p):
    v=0
    while n:
        n//=p
        v+=n
    return v

def vp_coef(n,j,p):
    return (vp_fact(n,p)-2*vp_fact(j,p)-2*vp_fact(n-j,p)
            +vp_fact(2*n-2*j,p)-vp_fact(n-2*j,p))

def slope_minima(n,p):
    for sgn,i in [(1,0),(-1,n//2)]:
        h=vp_coef(n,i,p)
        w=[vp_coef(n,i+sgn*j,p)-h for j in range(h+2)]
        for e in range(1,h+1):
            u=[v+e*j for j,v in enumerate(w)]
            a=min(u)
            yield sgn*e,a,[j for j,v in enumerate(u) if v==a],u

from collections import defaultdict

def fr_poly_mod_p2(n,p,r):
    # p is an odd prime; reduced representatives suffice.
    q=p*p
    pre=[1]
    for i in range(1,q):
        pre.append(pre[-1]*(i if i%p else 1)%q)
    inv=[pow(u,-1,q) for u in pre]
    digs=[]
    a=n
    while a:
        a,d=divmod(a,p)
        digs.append(d)
    digs += [0,0]
    # carry in 2(n-j), borrow in 2(n-j)-n, number of borrows,
    # first borrow, and the previously chosen digits of j,n-j,2(n-j),n-2j.
    S={(0,0,0,0,0,0,0,0):1}
    prev_n=0
    power=r%q
    for i,N in enumerate(digs):
        T=defaultdict(int)
        nr=[pow(power,j,q) for j in range(N+1)]
        for (carry,borrow,v,b0,J0,D0,A0,B0),w in S.items():
            if not w:continue
            for J in range(N+1):
                D=N-J
                c,A=divmod(2*D+carry,p)
                B=A-N-borrow
                b=int(B<0)
                B+=p*b
                if v+b>=2:
                    continue
                u=w*nr[J]%q
                if i:
                    JJ=J0+p*J; DD=D0+p*D
                    NN=prev_n+p*N; AA=A0+p*A; BB=B0+p*B
                    u=(u*pre[NN]*pre[AA]*inv[JJ]**2*inv[DD]**2*inv[BB])%q
                k=(c,b,v+b,b if i==0 else b0,J,D,A,B)
                T[k]=(T[k]+u)%q
        S=T
        prev_n=N
        power=pow(power,p,q)
    for c,b,v,b0,J,D,A,B in S:
        assert not c and (b or J==D==A==B==0)
    return sum(((-1)**(v-b0)*p**v*w for (c,b,v,b0,J,D,A,B),w in S.items() if b==0))%q

from fractions import Fraction as F
def Q(z):
    h=0
    while z>=3:
        z//=3;h+=1
    return h
x=F(1,27)
pos=F(1,26)
neg=F(1,27)+sum((F(1,3**(3*r-Q(6*r-1)+2*(r%3!=1))) for r in range(2,5)),F(0))
neg+=6*x**5*(F(5)/(1-x)+x/(1-x)**2)
D=(1-pos-neg)/2
print('conditional bad positive',pos,'conditional bad negative upper',neg)
print('density lower',D, (10**9*D).__floor__())
assert D>F(461,1000)
joint=(F(75740138,89813529)+2*D-1)/2
assert joint==F(68829863,179627058)>F(38318,100000)
print('joint plus-two and plus-three density lower',joint,(10**9*joint).__floor__())

odd_primes = [
  5,7,13,7,5,13,7,7,13,41,17,5,5,13,31,41,13,47,
  73,17,13,31,43,43,37,47,89,47,23,43,59,113,127,61,59,61,73,
  73,61,61,61,79,59,73,79,67,97,79,107,163,97,97,131,83,151
]
primes = dict(zip(range(11,120,2),odd_primes))
assert len(odd_primes)==55
primes.update({26:19,30:37,84:139})

def exact_local(t):
    p=primes.get(t,3)
    assert prime(p)
    n=(1<<t)+3
    rows=[small_row(d,p) for d in digits(n,p)]
    R=[r for r in range(1,p) if any(eval_poly(row,r,p)==0 for row in rows)]
    low=rows[0]
    deriv=[j*low[j]%p for j in range(1,len(low))]
    vals=[]
    for r in R:
        assert eval_poly(deriv,r,p)==0 or any(eval_poly(q,r,p)==0 for q in rows[1:])
        z=fr_poly_mod_p2(n,p,r)
        assert z and z%p==0
        vals.append(z)
    for e,a,I,u in slope_minima(n,p):
        assert len(I)==1, (t,p,e,a,I)
    return p,R,vals

def even_envelope_good(t):
    n=(1<<t)+3; d=n//2
    for m in range(5,2*vp_coef(n,0,3),6):
        if (2*n-m)%3**((m+1)//2+1)==0:
            return False
    for m in range(3,vp_coef(n,d,3)+2,3):
        h=4 if m==3 else m-Q(2*m-1)+1+2*(m%9 in (0,6))
        if (d+m)%3**h==0:
            return False
    return True

if __name__=='__main__':
    cnt=0
    for p in (3,5,7,11,13):
        for n in range(1,101):
            for r in (0,1,2,p-1,p,p+1):
                expect=sum(comb(n,j)**2*comb(2*n-2*j,n)*pow(r,j,p*p)
                           for j in range(n//2+1))%(p*p)
                assert fr_poly_mod_p2(n,p,r)==expect
                cnt+=1
    print(cnt,'direct-binomial digit-DP comparisons passed')
    for t in range(11,121):
        p,R,S=exact_local(t)
        if t in (11,29,63,84,119):
            print('sample',t,p,R,S)
    print('exact no-rational-root certificates: 110 consecutive exponents t=11..120')
    count=0
    for t in range(8,161,2):
        if even_envelope_good(t):
            assert all(len(I)==1 for _,_,I,_ in slope_minima((1<<t)+3,3))
            count+=1
    print('even density exclusions independently checked at 8<=t<=160:',count)
