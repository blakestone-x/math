#!/usr/bin/env python3
from math import isqrt

def split_part(v):
    q=1
    p=2
    while p*p<=v:
        while v%p==0:
            if p%4==1:q*=p
            v//=p
        p+=1
    if v%4==1:q*=v
    return q

def tau(v):
    return sum((1 if d*d==v else 2) for d in range(1,isqrt(v)+1) if v%d==0)

def pairs(k,n):
    target=n*(n+k)
    values={a*(a+k):a for a in range(1,n)}
    return [(a,values[target-v]) for v,a in values.items() if target-v in values]

splits=0
for k in range(1,25):
    for n in range(1,401):
        M=n*n+(n+k)**2
        Q=split_part(M)
        assert M%Q==0 and M//Q<=2*k*k
        X=2*M
        all_pos=0; removed=0
        for x in range(1,isqrt(X)+1):
            y2=X-x*x
            if y2<=0:continue
            y=isqrt(y2)
            if y*y!=y2:continue
            assert x%2==y%2==k%2
            all_pos+=1
            removed+=min(x,y)<=k
        assert all_pos==(tau(Q)-(isqrt(X)**2==X))
        assert removed<=2*k
        assert all_pos-removed==len(pairs(k,n))
        splits+=1
print("exact shift/count checks:",splits)

rho=0
for p,L in ((5,6),(13,4),(17,3)):
    for k in (1,2,5,10,13,17,25,65,169,289,625):
        v=0;x=k
        while x%p==0:v+=1;x//=p
        for m in range(1,L+1):
            P=p**m
            got=sum((n*n+(n+k)**2)%P==0 for n in range(P))
            assert got==(p**(m//2) if m<=2*v else 2*p**v)
            rho+=1
print("exact split-prime local checks:",rho)

odd=[]
for n in range(1,3501):
    M=n*n+(n+5)**2
    c=len(pairs(5,n))
    assert c==tau(M)-2
    if c%2:odd.append(n)
expected=[]
x,y=1,1
while True:
    x,y=3*x+4*y,2*x+3*y
    a=5*((x-1)//2)
    if a>3500:break
    assert x*x-2*y*y==-1
    expected.append(a)
assert odd==expected
assert pairs(5,15)==[(6,13),(10,10),(13,6)]
print("exact shift-five checks: 3500; odd-count indices:",odd)
print("ordered positive pairs at n=15:",pairs(5,15))
