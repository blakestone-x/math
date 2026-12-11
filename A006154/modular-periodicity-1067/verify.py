"""Independent exact replays for the A006154 periodicity packet."""
from math import comb,factorial
N=200
a=[1]
for n in range(1,N+1):
    a.append(sum(comb(n,k)*a[n-k] for k in range(1,n+1,2)))
assert a[:11]==[1,1,2,7,32,181,1232,9787,88832,907081,10291712]
count=0
for n in range(37):
    row=[]
    for k in range(n+1):
        num=sum((-1)**(k-j)*comb(k,j)*(2*j-k)**n for j in range(k+1))
        q,r=divmod(num,2**k)
        assert r==0 and q%factorial(k)==0 and (n%2==k%2 or not q)
        row.append(q); count+=1
    assert sum(row)==a[n]
print('PASS independent signed-power coefficients:',count)
pairs=0
for n in range(1,N+1,2):
    assert a[n]%2
    for m in range(n+2,N+1,2):
        d=a[m]-a[n]
        assert d and d&-d == (m-n)&(n-m)
        pairs+=1
print('PASS exact odd index valuations:',pairs)
def bound(e):
    k=0
    while factorial(k)%2**e: k+=1
    return max(4,k)
def matmul(A,B,m):
    return [[sum(x*y for x,y in zip(u,v))%m for v in zip(*B)] for u in A]
def matpow(A,r,m):
    n=len(A); P=[[int(i==j) for j in range(n)] for i in range(n)]
    while r:
        if r&1: P=matmul(P,A,m)
        A=matmul(A,A,m); r//=2
    return P
for e in range(1,17):
    m=2**e; K=bound(e)
    for par in (0,1):
        S=list(range(par,K,2))
        M=[[k*k if k==l else k*(k-1) if k==l+2 else 0 for l in S]for k in S]
        if not par:
            assert all(not q for row in matpow(M,e,m) for q in row)
        else:
            I=[[int(k==l) for l in S] for k in S]
            assert matpow(M,2**(e-1),m)==I
            if e>1:
                P=matpow(M,2**(e-2),m)
                assert (sum(row[0] for row in P)-1)%m==m//2
print('PASS even-tail and sharp odd-branch matrix checks modulo 2^e for e=1..16')
checks=0
for p in [3,5,7,11,13,17,19]:
    for e in range(1,5):
        m=p**e; P=p**(e-1)*(p-1)
        K=1
        while factorial(K)%m: K+=1
        inv2=pow(2,-1,m)
        def val(n):
            return sum(pow(inv2,k,m)*sum((-1)**(k-j)*comb(k,j)*pow(2*j-k,n,m)
                        for j in range(k+1)) for k in range(K))%m
        for n in range(e,42):
            assert val(n)==a[n]%m==val(n+P); checks+=1
print('PASS odd-prime powers, independent direct recurrence vs modular formulas:',checks)
assert [a[n]%10 for n in range(1,5)]==[1,2,7,2]
assert a[0]%10!=a[4]%10
print('PASS modulo 10 residues, period four and nonempty transient')
