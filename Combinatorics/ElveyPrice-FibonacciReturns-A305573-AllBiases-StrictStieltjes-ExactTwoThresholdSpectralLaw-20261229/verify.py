from collections import defaultdict
from math import comb
from fractions import Fraction as F
N=8
coeff=[F(2,3*k+2)*comb(3*k+2,k) for k in range(N)]
U=V=F(1)
for k,a in enumerate(coeff):
    assert F(27,4)**k*U*V==a
    U*=F(k+F(2,3),k+F(3,2));V*=F(k+F(4,3),k+2)
for P,Q in [(0,1),(1,4),(1,2),(1,1),(2,1),(4,1),(1,0)]:
    b=P+Q;p=F(P,b);q=F(Q,b);r=p*q*q
    first=[F(0)]+[r**k*coeff[k-1]+(q if k==1 else 0) for k in range(1,N+1)]
    A=[F(1)]
    for k in range(1,N+1):A.append(sum(first[i]*A[k-i] for i in range(1,k+1)))
    D={(1,1):1};firstD={(1,1):1};seen=[]
    for j in range(1,3*N+1):
        E=defaultdict(int);firstE=defaultdict(int)
        for (a,c),w in D.items():
            if P:E[c,a+c]+=P*w
            if Q:E[c,abs(a-c)]+=Q*w
        for (a,c),w in firstD.items():
            if P:firstE[c,a+c]+=P*w
            if Q:firstE[c,abs(a-c)]+=Q*w
        D=E;firstD=firstE
        ans=firstD.pop((1,1),0)
        if j%3:assert ans==D.get((1,1),0)==0
        else:
            k=j//3
            assert F(ans,b**j)==first[k]
            assert F(D.get((1,1),0),b**j)==A[k]
            seen.append(D.get((1,1),0))
    print(P,Q,'first and full returns checked n=1..8', 'fair count' if P==Q else '',seen if P==Q else '')
print('Raney beta moments: exact 8; first+full 112 exact checks; PASS')
