#!/usr/bin/env python3
"""Check the abstract Gutkin factor obstruction; all arithmetic is exact."""
import math
import sys

N = int(sys.argv[1]) if len(sys.argv)>1 else 200_000
lp = [0]*(N+1)
for p in range(2,N+1):
    if not lp[p]:
        for j in range(p,N+1,p):
            if not lp[j]:
                lp[j]=p

passed=[0,0,0]
union_first=checks_first=union_all=checks_all=0
for n in range(4,N+1,2):
    s=(n & -n).bit_length()-1
    v=n>>s
    H=max(0,(s-1)//2-1)
    U,B,E=2**H,2**max(0,3*H-s),1
    ufactor=[(2,H)] if H else []
    admissible=True
    while v>1:
        p,e=lp[v],0
        while v%p==0:
            v//=p
            e+=1
        if math.gcd(n,p-1)!=2:
            admissible=False
            break
        h=e//2
        U*=p**h
        B*=p**max(0,3*h-e)
        if e%2==0:
            E*=p**h
        if h:
            ufactor.append((p,h))
    if not admissible:
        continue
    assert n%(U*U)==0
    T=n//(U*U)
    crt=T>=4 and U<=(T-3)**2
    tests=(T>=2*B+4, s==1 and crt, s>=2 and crt and T>2*E+2)
    for j,ok in enumerate(tests):
        passed[j]+=ok
    if not any(tests):
        continue
    first=any(tests[:2])
    union_first+=first
    union_all+=1
    divisors=[1]
    for p,h in ufactor:
        divisors=[d*p**j for d in divisors for j in range(h+1)]
    for L in range(3,math.isqrt(n-1)+1,2):
        if (n-1)%L:
            continue
        for W in divisors[1:]:
            checks_first+=first
            checks_all+=1
            assert (L*L-1)%(n//W), (n,L,W,tests)
print(passed,union_first,checks_first,union_all,checks_all)
if N==200000:
    assert (passed,union_first,checks_first,union_all,checks_all)==([45820,34178,11827],46002,18560,46005,18568)
