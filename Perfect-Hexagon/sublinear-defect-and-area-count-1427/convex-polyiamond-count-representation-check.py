"""Check the canonical short-width representation against the independent
classical enclosing-triangle parametrization (Trump 2025 §1.1).
This finite replay is not the asymptotic proof.
"""
from math import isqrt, ceil
K=500
S=[set() for _ in range(K+1)]
def canon(v):
    f=tuple(v);g=f[::-1]
    return min(*(f[i:]+f[:i] for i in range(6)),*(g[i:]+g[:i] for i in range(6)))
for s in range(1,isqrt(K)+1):
    for a in range(s+1):
        for d in range(s+1):
            lo=max(s,ceil((s*s+a*a+d*d)/(2*s)))
            hi=(K+a*a+d*d)//(2*s)
            for t in range(lo,hi+1):
                k=2*s*t-a*a-d*d
                if 1<=k<=K:S[k].add(canon((a,s-a,t-d,d,s-d,t-a)))
# Trump uses outer equilateral triangle side P and sorted 3 removed corners.
# For b+c+d≤P, d<P, area≥2P−2; hence P≤K/2+1.
C=[0]*(K+1)
for P in range(1,K//2+2):
    for b in range(P//3+1):
        for c in range(b,(P-b)//2+1):
            for d in range(c,min(P-1,P-b-c)+1):
                k=P*P-b*b-c*c-d*d
                if 1<=k<=K:C[k]+=1
assert [len(x) for x in S]==C
oeis=[1,1,1,2,1,2,2,3,2,2,2,3,2,3,3,5,2,3,3,4,2,4,4,6,3,3,4,5,2,5,5,7,3,4,5,6,3,5,5,8,3,4,5,6,4,7,7,9,4,5,5,7,3,7,8,9,3,5,7,8,4,8,8,11,4,5,7,8,4,9,9,11,5,5,8,9,4,9,9,13,5,7,9,8,5,8,9,12]
assert C[1:len(oeis)+1]==oeis
print('PASS',K,'areas,',sum(C),'shape classes, both independent parametrizations, first',len(oeis),'OEIS entries')
