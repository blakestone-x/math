#!/usr/bin/env python3
"""Exact integer replay of the signed determinant isolation constructions.
Enumerates all oriented candidates after the proven short-interval bound.
No primality of target determinants; no exhaustive search over enormous A.
"""
from math import gcd, isqrt
import json

def primes_after(n):
    while True:
        n += 1
        if n > 1 and all(n % d for d in range(2, isqrt(n)+1)):
            yield n

def crt(congruences):
    x, M = 0, 1
    for r, p in congruences:
        assert gcd(M,p)==1
        x += M * (((r-x)*pow(M,-1,p))%p)
        M *= p
    return x,M

def at_least(residue, modulus, least):
    return residue + max(0,(least-residue+modulus-1)//modulus)*modulus

def oddprimefactors(n):
    out=[]
    p=3
    while n%2==0: n//=2
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=2
    if n>1:out.append(n)
    return out

def det(U):
    a,b,c,d=U
    return a*d-b*c

def mat(g,H,B,z,r,W,y):
    h=g*H
    U=(z,y,z+r,y+W)
    V=(g-z,B-y,g-z-r,B+h-y-W)
    return U,V

def check_target(A,U,V,P,Q):
    assert all(x>0 for x in U+V)
    assert tuple(x+y for x,y in zip(U,V))==A
    assert (det(U),det(V))==(P,Q)
    assert U!=V

def test_equal(P,K):
    prime=primes_after(4*K+2)
    s_con=[]; t_con=[]; H_con=[]
    for p in range(-K,K+1):
        for q in range(-K,K+1):
            d=q-p
            if d==0 or d%2: continue
            for i in range(3):
                l=next(prime)
                ss=(-2*i*pow(d,-1,l))%l
                hh=(p-(p-q)//2+1)%l
                s_con.append((ss,l));t_con.append((1,l));H_con.append((hh,l))
    s0,M=crt(s_con);s=at_least(s0,M,1)
    t0,T=crt(t_con)
    ss=s
    while gcd(ss,T)>1:ss//=gcd(ss,T)
    if ss>1:t0,T=crt([(t0,T),(1,ss)])
    t=at_least(t0,T,max(2*K+1,K*s+1,3))
    assert gcd(s,t)==1
    H0,Hm=crt(H_con+[((pow(s,-1,t)-P)%t,t)])
    H=at_least(H0,Hm,t*(2*t+4*K+1)+1)
    g=2*t; B=2*(H+P+t); h=g*H
    A=(g,B,g,B+h)
    U,V=mat(g,H,B,1,t,h+P+t,2*H+1);check_target(A,U,V,P,P)
    assert gcd(g,B)==2
    candidates=0; survive=[]
    for p in range(-K,K+1):
        for q in range(-K,K+1):
            for i in range(3):
                rr=2*i*t+(q-p)*s
                if rr%2:continue
                r=rr//2
                if not t<=r<g-1:continue
                candidates+=1
                num=p-q+g*h-h+r*B
                if num%g:continue
                W=num//g
                if (W-p)%r:continue
                y=(W-p)//r
                UU,VV=mat(g,H,B,1,r,W,y)
                if min(UU+VV)>0:
                    assert (det(UU),det(VV))==(p,q)
                    survive.append((p,q,r,UU,VV))
    assert survive==[(P,P,t,U,V)]
    return candidates,len(s_con)

def test_distinct(P,Q,K):
    D=P-Q;S=P+Q; assert D>0
    prime=primes_after(10*(K+1)**2)
    tc=[(1,2)]+[(-1,l) for l in oddprimefactors(D)]
    vc=[(2,4)] if D%2==0 else [(1,2)]
    local=0; exceptional=0
    for p in range(-K,K+1):
        for q in range(-K,K+1):
            d=p-q
            for j in range(D,2*D+1):
                if (p,q,j)==(P,Q,D):continue
                if d==j and p+q==S: exceptional+=1;continue
                if 2*d==j and 2*p==j: exceptional+=1;continue
                l=next(prime)
                tt=(d*pow(j,-1,l)-1)%l
                a=tt*(2*tt+1)%l
                c=((2*tt+1)*S+j-2*p)%l
                if a==0:
                    assert c!=0
                    vv=0
                else:
                    vv=0 if c else 1
                assert (a*vv+c)%l!=0
                tc.append((tt,l));vc.append((vv,l));local+=1
    tt,T=crt(tc);t=at_least(tt,T,5*K+10)
    vv,V=crt(vc);v=at_least(vv,V,4*t+10*K+20)
    assert gcd(t,D)==1 and gcd(2*t+1,2*D)==1
    assert (t*v+S)%2==0
    g=2*t+2; H=(t*v+S)//2
    assert H>t*(2*t+5*K+4)
    B=(t+1)*(v+2)+D;h=g*H
    A=(g,B,g,B+h)
    U,UU=mat(g,H,B,1,t,h+t-Q,2*H+v+1)
    check_target(A,U,UU,P,Q)
    candidates=0;survive=[]
    for p in range(-K,K+1):
        for q in range(-K,K+1):
            for j in range(D,2*D+1):
                rn=(t+1)*j-(p-q)
                if rn%D:continue
                r=rn//D
                if not t<=r<=2*t:continue
                candidates+=1
                num=p-q+g*h-h+r*B
                if num%g:continue
                W=num//g
                if (W-p)%r:continue
                y=(W-p)//r
                VV,WW=mat(g,H,B,1,r,W,y)
                if min(VV+WW)>0:
                    assert (det(VV),det(WW))==(p,q)
                    survive.append((p,q,r,VV,WW))
    assert survive==[(P,Q,t,U,UU)]
    return candidates,local,exceptional

report={'equal_fixtures':0,'distinct_fixtures':0,'reduced_candidates':0,'local_congruences':0,'exceptional_triples':0}
for K in range(1,6):
    for P in range(-K,K+1):
        c,l=test_equal(P,K);report['equal_fixtures']+=1
        report['reduced_candidates']+=c;report['local_congruences']+=l
        for Q in range(-K,P):
            c,l,e=test_distinct(P,Q,K);report['distinct_fixtures']+=1
            report['reduced_candidates']+=c;report['local_congruences']+=l
            report['exceptional_triples']+=e
print(json.dumps(report,sort_keys=True))

