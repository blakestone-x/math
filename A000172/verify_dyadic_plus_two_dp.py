#!/usr/bin/env python3
"""Exact local obstructions for Sun's Franel indices 2**t+2, t=11,...,40."""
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

def three_residual(n,e,a,I,u):
    d=n//2
    assert e==-1 and a==0 and I==[0,1,2]
    A=d*d*(2*d+1)*pow((d+1)//3,-1,9)%9
    B=A*(d-1)**2*(2*d+3)*pow(2*(d+2),-1,9)%9
    if d%9==5:
        assert all((1+A*r+B*r*r)%3 for r in (1,2))
    else:
        assert d%9==2 and min(u[3:])>1
        assert all((1+A*r+B*r*r)%9 for r in (1,2,4,5,7,8))


# Fixed independent witnesses. An omitted exponent uses the prime 3.
P={41:13,47:43,49:53,53:31,59:37,65:71,67:31,69:103,71:43,
   77:151,83:179,85:89,87:61,89:61,95:103}

def unit_check(n,p):
    rows=[small_row(d,p) for d in digits(n,p)]
    R=[r for r in range(1,p) if any(eval_poly(q,r,p)==0 for q in rows)]
    low=rows[0]
    deriv=[j*low[j]%p for j in range(1,len(low))]
    for r in R:
        assert eval_poly(deriv,r,p)==0 or any(eval_poly(q,r,p)==0 for q in rows[1:])
    y=[fr_poly_mod_p2(n,p,r) for r in R]
    assert all(v and v%p==0 for v in y)
    return R,y

if __name__=='__main__':
    tests=0
    for p in (3,5,7,11,13):
        for n in range(1,101):
            for r in (0,1,2,p-1,p,p+1):
                expect=sum(comb(n,j)**2*comb(2*n-2*j,n)*pow(r,j,p*p)
                           for j in range(n//2+1))%(p*p)
                assert fr_poly_mod_p2(n,p,r)==expect
                tests+=1
    print(tests,'exact direct-binomial comparisons passed')
    for t,p,R,S in [(29,53,[8,25],[477,1060]),
                      (31,61,[6,28,29,43],[1952,3111,122,2501]),
                      (33,5,[1],[15])]:
        assert unit_check((1<<t)+2,p)==(R,S)
    print('all 3 earlier mod-p^2 receipts matched')
    for t in range(41,101):
        n=(1<<t)+2
        p=P.get(t,3)
        assert prime(p)
        R,S=unit_check(n,p)
        if R:
            print(t,p,R,S)
        for e,a,I,u in slope_minima(n,p):
            if len(I)>1:
                assert p==3
                three_residual(n,e,a,I,u)
    print('PASS: all 60 exponents t=41,...,100 are covered')
