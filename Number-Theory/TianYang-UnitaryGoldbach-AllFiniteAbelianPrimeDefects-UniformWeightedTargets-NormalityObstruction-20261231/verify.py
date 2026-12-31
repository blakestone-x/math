#!/usr/bin/env python3
from itertools import product
from math import gcd, prod, ceil
from random import Random

def factor(n):
    result={}
    p=2
    while p*p<=n:
        while n%p==0:
            result[p]=result.get(p,0)+1
            n//=p
        p+=1
    if n>1:result[n]=1
    return result

def val(n,p):
    assert n
    n=abs(n);e=0
    while n%p==0:
        n//=p;e+=1
    return e

# Exact exhaustive certificate of a universal binary edge-label table.
m=6;rng=Random(20261231)
assignments=list(product(range(2),repeat=2*m))
attempts=0
while True:
    attempts+=1
    table=[[(rng.randrange(2),rng.randrange(2)) for j in range(m)] for i in range(m)]
    good=True
    for bits in assignments:
        found={(bits[i]^table[i][j][0],bits[m+j]^table[i][j][1]) for i in range(m) for j in range(m)}
        if len(found)!=4:
            good=False;break
    if good:break
assert 2**(2*m+2)*3**(m*m)<4**(m*m)
print(f'universal binary table: {len(assignments)} vertex assignments, {attempts} deterministic trials PASS')

# Small explicit roots with unique private semiprime difference supports,
# weighted coefficients 2,3. Each edge's two primes independently alter
# either endpoint relative to the baseline; check all 4^4 target tables.
L=[32,44];R=[109,2323];c,d=2,3
E=[(i,j,R[j]-L[i]) for i in range(2) for j in range(2)]
assert min(R)>max(L)
assert all(l%4==0 for l in L) and all(r%9==1 for r in R)
assert all(gcd(a,b)==1 for i,(_,_,a) in enumerate(E) for _,_,b in E[:i])
assert all(gcd(D,c*d)==1 and list(factor(D).values())==[1,1] for _,_,D in E)
P0=prod(D for _,_,D in E)
N=10**40
while gcd(N,P0)>1:N+=1

def crt(residues):
    x=0;M=1
    for p,a in residues:
        assert gcd(M,p)==1
        x+=M*(((a-x)*pow(M,-1,p))%p);M*=p
    return x,M

def local(x,p):return int(val(x,p)>0)

count=0
for targets in product(list(product(range(2),repeat=2)),repeat=4):
    rem=[(4,2),(9,(N+3)%9)]
    for (i,j,D),(u,v) in zip(E,targets):
        # omega(D)=2, coefficient has omega1, default shift=-3=1 mod2.
        left=u^1;right=v^1
        for t,p in enumerate(factor(D)):
            if t==0 and left:
                rem.append((p**3,(N*L[i]+p*p)%p**3))
            elif t==1 and right:
                rem.append((p**3,(N*R[j]+p*p)%p**3))
            else:
                a=N*L[i]%p
                lifts=[a+k*p for k in range(p) if (a+k*p-N*L[i])%(p*p) and (a+k*p-N*R[j])%(p*p)]
                assert lifts;rem.append((p*p,lifts[0]))
    x,M=crt(rem)
    lo=N*max(L);hi=N*min(R)
    x+=M*((lo-x)//M+1)
    assert lo<x<hi
    for (i,j,D),(u,v) in zip(E,targets):
        A=x-N*L[i];B=N*R[j]-x
        assert A%(c*D)==0 and B%(d*D)==0
        a=A//(c*D);b=B//(d*D)
        assert a>0 and b>0 and c*a+d*b==N
        # Compute the exact shift using only primes in the divisors;
        # every unlisted prime has exactly unchanged valuation.
        us=sum(local(a,p)-local(A,p) for p in factor(c*D))%2
        vs=sum(local(b,p)-local(B,p) for p in factor(d*D))%2
        assert (us,vs)==(u,v);count+=1
print(f'weighted private-prime CRT: {4**4} target tables, {count} exact edge shifts PASS')

# Exact diagonal identities on finite analogues; sparse construction's
# asymptotic normality is imported analytically, not inferred from tests.
count=0
for S in [(2,3),(3,5),(2,7)]:
    for j in (2,3,4):
        N=prod(S)**j;bad=0
        for a in range(1,N):
            b=N-a
            assert sum(a%p==0 for p in S)==sum(b%p==0 for p in S)
            mismatch=sum(val(a,p) for p in S)!=sum(val(b,p) for p in S)
            if mismatch:
                assert any(a%p**j==0 for p in S);bad+=1
            count+=1
        assert bad<=sum(N//p**j for p in S)
print(f'finite diagonal targets: {count} summand pairs PASS')
